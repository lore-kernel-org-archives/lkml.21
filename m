Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798521478;
	b=1R/YEtjmCgrbr6edKXrtM1Kcyyft7baNUMq9d7zxLzsiu3x6oRKpO8T3jWSVFUhx43v+
	 xlswq/ATE9l3DicUmIXhtuPkk8EziHuUyiGnCQX8zr5UxdHhhaFj8NU4VBRnAlJMzlOGA
	 HXPeBT66ngfiwN6dErux5Nwf1tD/Pkck4+KRjpmmwdKAB9n4afe2Je/gOV7RT42lrsoYy
	 mdhViY8LHVKQElJYYto8i4aP4HPYSvJ9h1WO9pGb24zMwPMiZC/DxlRRijpdcapmwbJJj
	 ug3GDejZsTh5Oi95viJ2zVMndNjlrvWoK7b6UgFS6ibpV0RyLUOZEJIpDO5KN7uP/XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798521478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rzwbaoMoE0wNX13kkFvO5/lib7t3I4IV0ENPIQYCJms=;
	b=T95jAqs+Opz8xoqV2Ucv40+cl+qBHujkrEkUIuNXGkSYOlYvCR8dR3LAUbsnVhZylUt6
	 lt0uVsYpzv7WrrXuXNtaOmPPU4kmglrvfEXnrX3uQEWtsQQeLS2+GJfdTqNX30m/IsZzj
	 Um19zwIp8eQ1Wm35IZ5fcXJAwf1O4+qS58Rp7+xX6+QEebKOuarFfVHlZoucXLlLgxiAq
	 aFJzlTmi/wIvA/KoprPlsUMTO1D50ZHkYG7BMK+SphYH66dMM7YhSE58tOCOEUD5kR+jB
	 qqv2BNqzIg58LltF2NlON0f5wt1853BMbGDscxwel6rAIudG5FvfkQaXR3H2l+cFw5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZUcH6+Hj;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC96D606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 05:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC96D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZUcH6+Hj
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c5cc57c6cfso3301053e87.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 21:17:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798521476; x=1799126276; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rzwbaoMoE0wNX13kkFvO5/lib7t3I4IV0ENPIQYCJms=;
        b=ZUcH6+Hjx+7HX+kmr4fQ+G40m7NEBsYV9/RyjYZYmsF4tYKU/VtnqD8QaAn1RzBcuM
         i28MPA1NSA65LnGP+GBJF/3exURt1NPq7CEnY7qsRhzAbEu2ZNV3WinmY5BcXLqy/tHP
         1FT5ptydBjUG8USzl0XJ51VqOaM2Qvvw7xAqzf01LyvozbaWBYJm1KBJYv0nsQYLEFDr
         BbC9rXy9TeJwGceXj9UiEgx6gTmBNBTlmkBpBS4zrAScE9vvtyV/OqpzXn+klh6pV6W9
         iMcacsvODQrtKXaFU3ttF53w2kNptDFERU8S/UXpSOuddPJPXmb5zAOZT0GQ186UfiuO
         FcUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798521476; x=1799126276;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rzwbaoMoE0wNX13kkFvO5/lib7t3I4IV0ENPIQYCJms=;
        b=kySUMEy7JqX4XTIQyRybTH+ZlqY5h191uGlyQxnlx6HwMj1+GZS2VAXdQ09dgNnVfJ
         sUG2x/SW1Dfe1H1u6sRMWWeTFTrm9QpBYQnhEOpS/Gy+8ov9E7DKA7GDqPHpzN7dJeWC
         QBhCalf8nURO7tWBCtUvkfSlZYAUGnYLwhSkzXrmpHTYi8wx3QvW7cQQQFPTkM1mjeWk
         BTsl77xMEvzldls8AAnR6vY5c4NtkwFoRH5yvIjSVQZWfGcP93j3C6axyvRn54CUcgha
         MPRIKNNa6wm+hOtOnVLJRX9tRyz46omk6t0gN/f+vpAvqlNEykZPW0vCPErSosj6HlL9
         shRw==
X-Forwarded-Encrypted: i=1; AL+hErGZqExt/KXYcqiErlIQ5WMVrH2y8oHPkLoVKtTPFipp1Gvax/RwsHC94fsFCrloHadozMFN+gLekgj94tQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmeu5Qymbf42NLsi6T+hciTHjuGkocnGfY7W1rZM1zh9Y5gVlo
	em2TlIipXiNue7BCLTUFMk42EbxRK4WsWpOAnyDxGao19PpNlu1Nb5E6
X-Gm-Gg: AZFdTZeuqyT4lJe3WxdM4h1nevPX3zapaQZUWXj6qGZ35WkvMGGuXSidV2HDNJoPZQ2
	vuISYByJxQRK/QOjHxE/sgNdD+OXqTuGHHx/SLlUNqumZqxi+4MusgOyY0s4g1HFLghfzkkXivI
	NdAlfzHAn57mDt7RJttTSPFDQJqEFXCVn1tkcHt3Mc3ylfxHFGpTGz99CpaEBqeY9YBMlsgF1Io
	atJbEYL6E7H6KYvD0R45n5g2uHeWuwbhwnKtVZqZV4OLaI11ZMKdeZGtTgX+ToUjAZDJ3vzRv9Q
	zuISKfrQIKtfy05izDleVKQeotadejlUbHCL9j3TNGFpn6ZV1EEIdRi+rkhn0Ilcjf37I2/I/kR
	xg4BkY35mv3RlBrss2VtTv04k8cCXREFN6PltQFMNohSZ/W6Vb4qXr9I/amY+pnWqAiCvBClwfo
	+a9l++u7HfqXmT+Y8+9tLMA5OjpQIU/tODK5I6rNiaTDXBgIYtRALRrAWH+5CYJkxORw5452hLe
	lu/QN1IDqZASY5s1xXtONQPWmK0RHeybRRlWHRIvJwP34JzxzUXYYxvjeapWt7TxBDKY242R+MH
	EO6+sFLxwo943B3e9H7vIzWZM18BLnROwLXYk91Fs5Mc7A/ZSPuD9vGcDqFJi37jjUboVDviO/x
	U1I4KfUjcjdbI
X-Received: by 2002:a05:6512:696:b0:5be:5199:1c11 with SMTP id 2adb3069b0e04-5c5a3d2cf82mr5097735e87.60.1798521475572;
        Mon, 28 Dec 2026 21:17:55 -0800 (PST)
Received: from localhost ([185.169.100.78])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea0a4absm5661835e87.50.2026.12.28.21.17.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 21:17:55 -0800 (PST)
From: Igor Akhmetshin <i.t.akhmetshin@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH rtw-next] wifi: rtlwifi: rtl8192ee: do not start the keep-alive of the firmware
Date: Tue, 29 Dec 2026 08:17:53 +0300
Message-ID: <20261229051753.3265-1-i.t.akhmetshin@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

After an association the driver sends H2C_92E_KEEP_ALIVE_CTRL with 0xff,
which sets every flag. Bit 2 selects an ARP response instead of a null
frame, but this driver never tells the firmware where in the reserved pages
that frame is.

On a router with an RTL8192EE as a station, the AP went off the air for
about a minute, for all of its clients, ten seconds after each association.
Ten seconds is the period given in the command. With the keep-alive off
this no longer happens. The frame that the firmware sends was not captured,
so what exactly upsets the AP is not known.

Switch the keep-alive of the firmware off. mac80211 checks an idle
connection by itself.

Tested with an RTL8192EE as a station (big-endian MIPS, Linux 6.18 with
backported wireless and other rtlwifi changes). On Linux 7.4 this is
compile tested only.

Fixes: b1a3bfc97cd9 ("rtlwifi: rtl8192ee: Move driver from staging to the regular tree")
Signed-off-by: Igor Akhmetshin <i.t.akhmetshin@gmail.com>
---
RTL8188EE, RTL8192CE, RTL8192CU, RTL8723BE and RTL8821AE send 0xff too. I
did not test whether their firmware does the same, so this patch leaves them
as they are. I can change them as well if you prefer.

 drivers/net/wireless/realtek/rtlwifi/rtl8192ee/hw.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/hw.c b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/hw.c
index 0004891..aba537c 100644
--- a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/hw.c
+++ b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/hw.c
@@ -659,7 +659,11 @@ void rtl92ee_set_hw_reg(struct ieee80211_hw *hw, u8 variable, u8 *val)
 	case HW_VAR_KEEP_ALIVE: {
 		u8 array[2];
 
-		array[0] = 0xff;
+		/* Off: 0xff also selected an ARP response as the packet, whose
+		 * location in the reserved pages is never set. mac80211 checks
+		 * an idle connection by itself.
+		 */
+		array[0] = 0;
 		array[1] = *((u8 *)val);
 		rtl92ee_fill_h2c_cmd(hw, H2C_92E_KEEP_ALIVE_CTRL, 2, array);
 		}
