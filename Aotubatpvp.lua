_G.AutoEnablePvP = true -- M có thể gán biến này vào Toggle trong UI của m

spawn(function()
    while _G.AutoEnablePvP do
        task.wait(1) -- Kiểm tra mỗi giây để tránh lag
        pcall(function()
            -- Remote này dùng để tắt chế độ bảo vệ (Safe Mode)
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EnablePvp")
        end)
    end
end)
