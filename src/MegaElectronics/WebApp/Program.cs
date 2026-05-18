var builder = WebApplication.CreateBuilder(args);

// Add services to the container.
builder.Services.AddHttpClient();
builder.Services.AddControllersWithViews();

var app = builder.Build();

// Configure the HTTP request pipeline.
if (!app.Environment.IsDevelopment())
{
    app.UseExceptionHandler("/Home/Error");
    // The default HSTS value is 30 days. You may want to change this for production scenarios, see https://aka.ms/aspnetcore-hsts.
    app.UseHsts();
}

app.UseHttpsRedirection();

// 1. Zastąpione MapStaticAssets() standardowym middleware dla plików statycznych (CSS, JS, obrazy)
app.UseStaticFiles(); 

app.UseRouting();

app.UseAuthorization();

// 2. Usunięto app.MapStaticAssets() - w .NET 8 to nie istnieje

app.MapControllerRoute(
    name: "default",
    pattern: "{controller=Home}/{action=Index}/{id?}"); 
    // 3. Usunięto .WithStaticAssets() - ta metoda również nie istnieje w .NET 8

app.Run();