Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832168;
	b=0pW97LzPW7tVDF9ZnSOAII2nvDyJQ7+4L+VhflFUihWcqD1/rGpf/7suYrAvL0JZfSnM
	 xAWn1SLUSxUnvC9QETQGGsZjAn/IVKtqQuH/5C9APwnhX6NKMl936Gvzx0zB7EaPg/hA0
	 Ok+kj5AwifA4QEpzgP4s7l8EzJ5PO+Gok+icVF5sidyTSsAzmf+ISOyHyPt5Acy3f1pGX
	 MouRRttYjVr43V4OcGYNoBykM+LGDoLZBSNq3RA09G7jFodWhND/7geBDT7Mtp5NDTox1
	 98p7VQ+gvCdy/uBnMOLxhqOTZ97DK/SfOSQX3j6ErWE5o3MauYTykv35KS+lCxZb71A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 To:Cc:Message-ID;
	bh=op9EY7rGZubQ2dum9KCIBIpYLCzYh5CfuMjjl8ngHao=;
	b=cMinE5EeDyfZmtjUQDjwOuIbqXCZZ6rNLxDqJ7zxKMwhl/AkpNAOmHAyecEexezfMaJc
	 WpJwRslzz1re6otZn1qgiag+M3E+iELphp/Z2EMQHZ2GidUjxnZtkaABxYB0dZ4y04OGq
	 giXcOUzohPrY4RVqLotvGpGROKwJTvoycyqaXjYHXnmA8StB4PZYVSk3LKF5Hb6a20APi
	 tgBWlNNjacnaImzFOkU3pzJ+2OSbhMM+j2aEmQTPe6aKpYOHyp3NNA+oP8L04hyKtHRLD
	 g3ZRVCnv4Y/Lq6HPAUDxMdWJl/LxgAP/W36pyGQLPMKwVnyc/mtLsCzh5oeJMy2h/5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UgozzAqo;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6853606A686
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 19:36:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6853606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UgozzAqo
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so45677205e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 11:36:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832166; x=1799436966; darn=vger.kernel.org;
        h=message-id:cc:to:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=op9EY7rGZubQ2dum9KCIBIpYLCzYh5CfuMjjl8ngHao=;
        b=UgozzAqoKCOnuh7J1PPtvzbeqfesvHi8G5HQaTk04SmcNu3pAjJ0wop1N8y9Mv1HLa
         WT/b6LXH1VAwgjQmkoo0IdeW33yNG0PPK2g2D31+GLVt1LeNi0gvNVg0YTn2ZeuF1skN
         Ng6cHHB03igdpkGOUO0RIKHfpSy0CC4aKr6U/djQMnAk3mgLaljIKgFoPgZmva7tDNSS
         AnxeiyP53pObyY6tn8fCr1fFzxg9TZpGUrdUa9Z6Bd7f82OuX9CqiEep7PXZSpYAJCE/
         RY4nzqRjsbhO48Q+czgTm/C/7ErWBNpAtHhST1svRAfoU/3hFFdOB4YS4nW0meZJaPxV
         KCLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832166; x=1799436966;
        h=message-id:cc:to:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=op9EY7rGZubQ2dum9KCIBIpYLCzYh5CfuMjjl8ngHao=;
        b=Vr5wc0lu6a/9M4NCcNyMqTLnjXNiRL6IZbD/T1IZX+EDyX2i1YXIHFO2mm0K8VLaWI
         Y2K8w55drBedZmmkAKQvVn1DGOQhNB5qwY/wi/f2X0YjPhYVBzr4932UwI6z3n7w3cbb
         2NJIvAuVB0XcZCK5XhsdvvZ3LFtqNXNV5halpSub/dhzvurBC1hv6pgrAa29t9JCrYCQ
         vLc6hiO37zqnzqy9MOzZwK/zfMOE31cql92CuuibcDo/bh5+rejp33JaY3gPT0cJpXlV
         ZiOzBs+ruWr/wH2CSLzpTunzCmTaMkpjeJ7P+LvzqKp7MYpNGG8/+0aoNGlD35fxlTCP
         Oexw==
X-Forwarded-Encrypted: i=1; AL+hErFDMsc7LoBvUZBWmCxDDJR72i9woBSxpvyi2dcaL9Szss8utk2XbC50LTHi3gQUuybWspF1hu/06nM9bvw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0GIdRn/k59c26AaDrHy3egg4Fd7xEzfbcDG+/A2LvZlrSB/v1
	+k73Uk/GpwzuYR0ADp7kmDRdHm/KhNAo4AA44a0lNkIKlom6iY/Ivqn1
X-Gm-Gg: AZFdTZdI5kwnKg6kZbpunShMEpRw4PrCgaXXdAPoSi3YCZe31fsCj4tB7E6neUP1oy/
	G8kchwBZtwz+Q/Ic+UoujB7kUY2gcdvrdPTwmpLASFdngdgdOsIfrV1ymgrdE+kFK5ZrlSyJK6T
	BuzbQ1Zk+VZH5WCLwIo4hF0dFp72N5v+/Gi5KAikeO8UCiECRvzVp6i9cTmOrnJ3PGTMh6VoQv8
	fHPRomXAKaI16BVG0cwfs8U++5zZ9QXFRp/85CVVqJvSGu3uw7FJzllG8CZMkEi7/prlATEpCDW
	mBp8eVxtcr9mLK8lWWLocnjdlbL48m7hxniJP+8V7eleSGXlyr6NKb5H/GHV9GovHFX/7LTqi0Q
	BuBATW+kP7E/nehH/z0eMC3zjU3n0iV3FVnK1x1nZbgBd3zXje5wZpLpzlIsPE9N+uNgq2aujEi
	XGHNR1dW576eHfVPTMYXfnvEGvdwyxGjaLX75yx4xq3rH7GCrJiEX7wNL0zahZyWLd1VFX4K48K
	VgHhHccJBjv3sN+1pL0aKC2jmsOnmEmBc/KcKBh72NbmKmwyV+VQc5AYnDmv9cb6cMDp0oN3MEb
	APIx4zkFhL3NHeuZ2gKpTVI6yC+ZMFVQKWeoQVsoxKwS8omUTCCPiPJiVp0txNDWoxipx2VMl+S
	aFlMidvHFDXx1+izhNsssI5gMpALuNv4=
X-Received: by 2002:a05:600c:4e41:b0:4bd:8bd5:f38a with SMTP id 5b1f17b1804b1-4bdcf892644mr477201695e9.10.1798832166177;
        Fri, 01 Jan 2027 11:36:06 -0800 (PST)
Received: from [127.0.0.1] ([2a0d:e487:45f:3006:762:d762:6d84:7da9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f18da294b6sm2628633f8f.49.2027.01.01.11.36.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:36:04 -0800 (PST)
From: =?UTF-8?q?Isma=C3=AFl=20Bahloul?= <i.bahloul01@gmail.com>
Date: Fri, 01 Jan 2027 20:36:01 +0100
Subject: [PATCH] usb: typec: ucsi: acpi: Add UCSI 1.0 quirk for HP OMEN
 15-en1xxx
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Message-ID: <179883140792.68783.15858321292083105111@gmail.com>

From: Ismaïl Bahloul <ismail@ismailbahloul.com>

The USB-C port on my HP OMEN 15 (board 88D2) never shows up in Linux. The
EC reports UCSI 1.0, but the ACPI code never copies the version to the OS
mailbox, so the driver reads 0 and bails out.

Same problem as the HP ZBook 8 G2i 14 (8ED9), so reuse its quirk.

Tested on BIOS F.30 with a 7.4 kernel and a phone: the port shows up, PD
works, and it survives replug and S3 suspend.

Fixes: c1b0bc2dabfa ("usb: typec: Add support for UCSI interface")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Ismaïl Bahloul <ismail@ismailbahloul.com>
---
Two odd things I noticed, probably firmware bugs: data_role says "device"
even though the laptop is the host, and the phone gets a bogus alt mode
(SVID 1c46). I haven't tried DisplayPort output yet.

 drivers/usb/typec/ucsi/ucsi_acpi.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/usb/typec/ucsi/ucsi_acpi.c b/drivers/usb/typec/ucsi/ucsi_acpi.c
index e685b65..5b579d3 100644
--- a/drivers/usb/typec/ucsi/ucsi_acpi.c
+++ b/drivers/usb/typec/ucsi/ucsi_acpi.c
@@ -271,6 +271,13 @@ static const struct dmi_system_id ucsi_acpi_quirks[] = {
 		},
 		.driver_data = (void *)&ucsi_hp_ops,
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "HP"),
+			DMI_MATCH(DMI_BOARD_NAME, "88D2"),
+		},
+		.driver_data = (void *)&ucsi_hp_ops,
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "LG Electronics"),
-- 
2.98.0
