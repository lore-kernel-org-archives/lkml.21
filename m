Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997415;
	b=p0x+L2FqAqCSBBPD3U/OBRMYGj5ddc+LQteAOmeBaTbujpcfqiIKDqG1niX+tK9wlhkz
	 OWYObnK5iIGVcTCwjgyNeOdoRmDDZ9L+ZjPM8QnMTl3awjg9M+in++gJa5Ft1urEFtKLm
	 zragLz1B2ZEaxY+2IxkQESRlSt/MIvAKN6YvyTFLLbWP9mFTGv1xqaVYsn4dyY5wt78rA
	 xs3EEoyw5AnuxvOQ9cHexnPtnWCsoxmxMVGKoqQGgC1IBb39sA9TYVQSUqt6PYogMvPfi
	 Vo9fi9KkvEby2Jfs3Gz52MzhDWny6U8G4bqhsm7tPXidDw7SCkTw/30lGRG4pJSV3Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=msuHfBc5sJG81B/FW1sZPuAbQ1TVGthurkXETgUHqpY=;
	b=aU7joxjlYjlhj/Ub1kFRKA7YPXel9/SQjlpAFaiPhmbss4H4bZx/7Db86uT74UVpMX9E
	 /xv/QAJsxiOZnpKX0INuJARO860M5vxkRPj8nYhrpp3aAAM1Z9ihMIOGN0q7MTVtx5twS
	 G5uc40me4hcomofnu/uVghugTffJiZ1smnPNieF+UPHca+KpgdFIbuwWxsbtPznev9oLD
	 oo6nVJcp6CW0xhCVCTIM5usPeOJhD6zzVGFm6rnxJr3qhEZYb7ctz3wFeXZQHF29lSl5e
	 c3QC9lsiMS5BGGlguAhjD69LItOXiS8pljoQlNyP50IDamXO00Utc8Q2pTwv9qppmfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ho/V+Nqk";
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B9BE606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B9BE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ho/V+Nqk
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f1900fdf04so3172615ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:56:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997415; x=1797602215; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=msuHfBc5sJG81B/FW1sZPuAbQ1TVGthurkXETgUHqpY=;
        b=Ho/V+NqkewYwIlCLsRCzxWwq0vMZec4O0UEH0dvJG2wrFPi6T/PVQ4eaJ69L6nv7P2
         2rIyVr3aiHuM8KOdZStMgOmsAKQ6Mago5m5ahgqfLFMiLwhHVA+l6ZsWuXIX+Cv4RUSZ
         d3rOkUKyjrBKGa9uNEthjfCrGAgYq/+ekexCWd4I2rrAkZ6FGB7WJRdnwXT5ISjaoO0T
         nPwiZ+szY8zz/xtuUuVvAaKsAepf/2ls1bqEdbe0ufJyK4YJeUHG6WHn1rYrwIWlw3C8
         JCqTVtom2BmqKER57RsKjHqYHzcIr28oCloIPLPHONKyoxoVSohi+6ZSdXPkXBuY2ayC
         CxIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997415; x=1797602215;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=msuHfBc5sJG81B/FW1sZPuAbQ1TVGthurkXETgUHqpY=;
        b=eBBfVCZrrprQYTB7lxF78QtBn2s37wlF8GqaYANzQwK3xLSeq4nvzlBg9taXLZst6o
         yp9cgO8jGcwVC+aliqO84jOOz66MSkyMmO1kyceGVLBaLZ0RqQO/45zrgyNcmp7Ns7+k
         lm+i1/iUQIojN0Gg7eJv1Qc+63MD81BRdYjZnxtFsAAXAysoUMfmGpJlElSbcDLR+Hmy
         UfX2vVO44AnXeqyUbCqNxFWTyrBpU4fXutPHR80KoQG9/cNYgpXXJOrMIpFSqWKPgSoX
         btUsbJkK2i6gVz1DcJsdGYxswYez82smWC4C/1fFKQNwFYH/d5wdnFD+oinbF330TiL1
         iPIQ==
X-Forwarded-Encrypted: i=1; AL+hErFFpiUb5z/cbkY7LlE8EMZgbNmVWTrt9zAnvmaFfOvcPGDRyOEjL/KxNELlU0OH23UVItzficcjHV2HP20=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgeg2HZga2X7ZWaKaIVTSgYaMtj1ZwwkKZCFv/0hQ/FyhfQdaw
	XG5vCoys1M6R9oZLW/wKRtkwCD22+iTP95x2kCuq36/jFwlIC0uafs6b
X-Gm-Gg: AZFdTZegB+RY/T+M64xBTIM80HcleeefJ8GL/MQ/xiqfD4Ec1dMihWwcFZ5jdyOG2Ch
	CxqedVOv4neXnUtM7r6a3pPzungyoOknBDcnDYns466uGYX7Hy+Qnjwj/Ghmrt+FQV9WExBLlgO
	j5dw4zhA58waSGV/B2qfauCii278ratX3jyWgiNsEJb/FIYRk33VZia1Di/v1VS+hqceUnDsu7I
	JRHhyhqC4LwDVR6HqRaGPV2XDOLLMb+irZ4BW84WBOSeWe0vtj8Z0axD1/W8vy0kF4s5gjpeBhw
	1W3YoPxp9YEP/gVmfy3T003Cg+64gavXp2t6X82mtUumbvA+YEHAUvXLynftAHau6Qt1c/PtTZF
	zzmhIR5vzDWGgp4mvl8RIpttUfKQeTrD4wyIUaLdGxiWLk1IWwPTnEnd/wTQIgmatoRCEvEDlpO
	Vgu/+0XlawV0qL/0+CHSYXjkJ0K2XuUWq49gKb+MWuiIgkIBK8lrh4sI781hhfziCiyGJ8uXSu/
	YnkvT5u5QFROyDNTmUc4Dj9lT43olWOVgiqfOsT0RtTS95FHX7SDYDW0E48eDzDbHV+DTFnv76O
	lDxzhqi5yxxPaYzBT1tr66gZspMBifxw2MD4B1Hj126uPdub66M/1FEx5A66hM70PMuoOLo9U8K
	X0I2cdGZvnPVqBeo73zvdngf3c3fEHE+A/FZ1ctzeSQ35DdyAQK+hMmmzT0eYNFY=
X-Received: by 2002:a17:903:1a4d:b0:2ef:e20f:3edf with SMTP id d9443c01a7336-2f47bb0fcb5mr27172405ad.13.1796997414387;
        Fri, 11 Dec 2026 05:56:54 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9760e5sm19040175ad.12.2026.12.11.05.56.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:56:54 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 11 Dec 2026 22:22:51 +1100
Subject: [PATCH] MAINTAINERS: Add Aveline Noir as coretemp maintainer
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-hwmon-coretemp-maintainer-v1-1-1aeca7b6cbe2@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMSw4CIRBErzLptUTBX+JVjAtgyqFNgEmDn2Qyd
 xd0UYtXqXoLFQij0GVYSPDiwjk10JuBfLBpguKxMZmdOWmjtQrvmJPyWVARZxUtp9oCUYfzca/
 h3Aijqf1nwZ0/P/f19ufydA/42oV94WyBcmKTD73KwhOnbbSlQmhdv45beW6dAAAA
X-Change-ID: 20261211-hwmon-coretemp-maintainer-47531ebbde21
To: Guenter Roeck <linux@roeck-us.net>
Cc: Jean Delvare <jdelvare@suse.com>, 
 Dave Hansen <dave.hansen@linux.intel.com>, linux-hwmon@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0

The coretemp driver is orphaned. I'd like to volunteer to maintain it
and share the workload with the hwmon maintainers.

Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
 MAINTAINERS | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..bf51f14b1486 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6901,8 +6901,9 @@ F:	drivers/firmware/coreboot/
 F:	include/linux/coreboot.h
 
 CORETEMP HARDWARE MONITORING DRIVER
+M:	Aveline Noir <jm5905938@gmail.com>
 L:	linux-hwmon@vger.kernel.org
-S:	Orphan
+S:	Maintained
 F:	Documentation/hwmon/coretemp.rst
 F:	drivers/hwmon/coretemp.c
 

---
base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
change-id: 20261211-hwmon-coretemp-maintainer-47531ebbde21

