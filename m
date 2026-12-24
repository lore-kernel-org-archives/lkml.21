Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798156084;
	b=w+uUa50CZb0uA1oHkJ5QtLPzQld5tk5L/rTRpSxKPtJOqnm6J7hpeqjwsejXinGJmMnV
	 /mvfBsFECta+Ew85VKspHcThvbg2a2/sgEIEqujIympNz0y39CaFDeriK7pMZTvBnJarG
	 GhA3cqFHuYLE8bB8IwL+tQU7kOXzF1mjEAgMhTbebkTDyxYwt34FhSXIdUigZ4Fnqja8I
	 GA+qEhtmjxCo3X7XosSf7msX5mXQAiw7L7RpX9UG9qXSZSFq1QdAny0D0ZaXEEHuN1XBJ
	 NsLFR3EJIg0ir9GKekFTWigOeYMXDKYElVEamgb5IBsGEwRWo0hm9jbGgd1fOOUPP5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798156084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=EEjjWNxno+3TTgsK2pp6HM6P22L4D19f9i8QyBYhjnA=;
	b=P3x7uuogafama0Xi7LVlL6oH0XjGb3bYjAYEXRNhmmglA4CZDz1KSm6G0SlAvck7qrgI
	 sG7uFyiw/br9H/9c3OEEaHBr1zXgEePZ0v1EObSWzfjqZtmEO6jKiUEzssqjOs9DI28fJ
	 oeHqIO5MzTa1EOQoGRR18Z4o/HsYU2PG4s3uvlm89AEEAOMpJe3VpNSZOUwZpuiTUV2OJ
	 ookAZsQIqOPO2DYhWrjzc+UEFuEGe5HS1hpEZQwnBXdIM7d0cAeTcfgN/iX2uy7XJAs1K
	 mIg91MtBS7gMHK2AwnQXQqmv3o5pXw2SwZcOdcv9JI/s1h7ft8Kd/CgWQDPpUpQeNZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpRKXPa8;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58EC1606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:48:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58EC1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpRKXPa8
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-952a565e2b2so218067685a.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:48:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798156083; x=1798760883; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EEjjWNxno+3TTgsK2pp6HM6P22L4D19f9i8QyBYhjnA=;
        b=fpRKXPa8HR3rAjvIeARhVSiMyb/1be/U3TmJ20hBTT+8rJCiXoLOG7yQ8H67dGbdWN
         er9082EdjQZ7Rz5QDHi+c4LlBOJ6iYXXzCSbe8bcd6ALTtf1TWzaVfP3ZFcZKGpV87SH
         G9J+mCRXkONp6e8H5cvzq0CCp87Tm3LrFVYat7BXKvuGx80pZEO8EniwEmL4hRnqWVww
         AnhyENgR/TP7VcAOqyqYmb0sTuDMHwld+6lfR8lJh5M+5A7+0r1Q43EMzx3Md3BO4tix
         pb7cbNYCZJ4TwhWO3oO2Jjz/mKJQFRPB9XMmAfbcbAr5Dy6pyNi+BGQAPXXV7ejpSVKf
         Fqrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798156083; x=1798760883;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=EEjjWNxno+3TTgsK2pp6HM6P22L4D19f9i8QyBYhjnA=;
        b=zO9P/nyXO3d6On/nTkR8YQkBxJW29ySqxROLW780UKF1jN25yxdAWNvPWGvMKVN6T7
         VaLnj7ak9p1bLworDWgIT2YwPy8G0Q1FBp9jDSe9zGyDNol/5wgX7wPVsCJSxjpGoKRJ
         5Pr7QriXFpLKeEL35TRSnGqYH4bZWHgUa2LBt9DKJELYLCbVJHDzSGOj9yRigjcodi+P
         f7BzJ7s7sCX+CWeUI8MzR4hev7XbyZ/Rg+H9Mqsjf5emSsdHKscewTTZlS7xfAqYNItd
         eD2feORfzn2eYVVi5tzzww07NZ2M0HktmSlThFjbOHeKKe8Wpbw3p2UCW/VHfXtI7eZ2
         gfaA==
X-Gm-Message-State: AB4q+uFG1W0e87v1BwOB5ZmJtehFds4TRmDE9smIKzMxQVG9NR06lcCL
	6Big3oV4yEeUdMle9Jss8LEf8htxlaZUH9eStfpsu956gnPXHItWuzLsad8yHs31kH4=
X-Gm-Gg: AZFdTZc6NtrO0dakdONrAkSxlKrzjz9O8+AJFmLr2Mkjd3/wpOaF5yBF7kHMNIihica
	HaQF/6x4zPc+57DIo1042EDZTqCpIwtoYu7r2oAMlFYh4Ap2lYvVnTjc+vR/aBcezXWx7vK+X2v
	bfBjm8s7nc8wUwoEXuWrzdBWtKziIpZUiKWzNSn0YCE3QzAoRBjw4ksC4zuXE/9u0Gc9Cngw0Pe
	sg3ntLIZOl3goZW4esxFtzCEpCBmfKklwU0wOMOUjtQCee42WKHTobrpt02BAdM0hoQsq7uvXdc
	2XR9pABNtAtd2pTPS4Zv/QTl+lLF7C3LkKFqrL/mlGDRaegxa4YKZ4FllZHc3FxVgQNbwfKcFeE
	JCidTCLrIZ4RVZ48xExnc1j9TUzGDd1OeGt5duDw15GHspOgIV1seYU6mbhJrAjtVBQmi2lTzCb
	1js3/LTOao/7QB6SWycwUR481HN+kM5YZKETmyqeT59ikOIjXQyQBdmPY18DbBwafCS5aYPvSr5
	NOwNHpeyT9Z2+tbQD39l5rHdEKVRDitOm3MYTY5v5oU9mNQcMQXayRMYk27WT2XcZ6VOVOqTQx+
	171ktVrXvtyylSHIUPD+PUi0nIeEleXGuARpQrCM2Hxtg8d0bA24xQJuHPlR7SGuDgpSEP8tg2a
	nGSDX
X-Received: by 2002:a05:620a:440c:b0:94c:96be:5ae7 with SMTP id af79cd13be357-9562d278eaemr1845659685a.15.1798156083217;
        Thu, 24 Dec 2026 15:48:03 -0800 (PST)
Received: from localhost ([72.53.202.194])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9545394e5dfsm1062548785a.4.2026.12.24.15.48.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:48:01 -0800 (PST)
From: Felix Huang <akafelixab@gmail.com>
Date: Thu, 24 Dec 2026 18:50:34 -0500
Subject: [PATCH v2] nvmem: m24lr: fix big-endian register value reading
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
Message-Id: <20261224-m24lr-endian-fix-v2-1-8b9af00306b8@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NQQ6CMBBFr0Jm7RhnrCa68h6GBW1HGAOFtEg0h
 LtbcO9mkvfz/5sZkkSVBNdihiiTJu1DBt4V4Joq1ILqMwMf+EzMBjs2bUQJXquAD30jE3vHzhp
 LBvJsiJLjTXkvf5xe9iluXD1ro9E09vGz/Zxo7f3RT4SEbE7kvT/mc7nVXaXt3vUdlMuyfAE5D
 dvGwgAAAA==
X-Change-ID: 20261224-m24lr-endian-fix-212dc2cb4b14
To: Srinivas Kandagatla <srini@kernel.org>, 
 Abd-Alrhman Masalkhi <abd.masalkhi@gmail.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, kernel test robot <lkp@intel.com>, 
 Felix Huang <akafelixab@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798156236; l=2603;
 i=akafelixab@gmail.com; s=20261128; h=from:subject:message-id;
 bh=ZB+K8Ruqy96c5S9wSDLwfVHbukrTHO1b6qvBGvt9UnI=;
 b=2N/OqvuQ1zlbmbOSIornN7ihSB7Q7Z/bqYHqMmr68fj7wjJQCCZSC9l38wPexmnGlXqkG30Xp
 C981uHVXlfVDJZ3Qx0D6ZaFS9lb9d70iF+i8ZyMDaoeu6zBjXgJuxJQ
X-Developer-Key: i=akafelixab@gmail.com; a=ed25519;
 pk=Axl3BM1UWa+m0/AWcEhRIdIk/WY9FnY4wZkyQn64uVY=

m24lr_read_reg_le() extracts 2- and 4-byte register values by
casting the __le64 input buffer to __le16/__le32. This truncates
the integer value rather than reading the leading bytes from memory,
which works by accident on little-endian systems but yields zero
padding on big-endian ones.

Since input is zero-initialized before the read, a single
le64_to_cpu() conversion produces the correct value for all sizes:
the valid bytes land in the low bits and the zero padding stays in
the high bits regardless of CPU endianness. Drop the switch and
use it for all register sizes.

Also validate reg_size before calling m24lr_read(): it must be a
power of two and no larger than 8.

Fixes: cd5c5e0231c5 ("eeprom: add driver for ST M24LR series RFID/NFC EEPROM chips")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/r/20261202123040.QucVF99z-lkp@intel.com/
Signed-off-by: Felix Huang <akafelixab@gmail.com>
---
Changes in v2:
- Drop the switch and use le64_to_cpu() for all sizes (Abd-Alrhman)
- Validate reg_size before m24lr_read() (Abd-Alrhman)
- Link to v1: https://patch.msgid.link/20261224-m24lr-endian-fix-v1-1-2451ddd31dd9@gmail.com
---
 drivers/nvmem/m24lr.c | 21 +++++----------------
 1 file changed, 5 insertions(+), 16 deletions(-)

diff --git a/drivers/nvmem/m24lr.c b/drivers/nvmem/m24lr.c
index 04bec3a5b138..a892a0ecb95b 100644
--- a/drivers/nvmem/m24lr.c
+++ b/drivers/nvmem/m24lr.c
@@ -13,6 +13,7 @@
 
 #include <linux/device.h>
 #include <linux/i2c.h>
+#include <linux/log2.h>
 #include <linux/module.h>
 #include <linux/nvmem-provider.h>
 #include <linux/of.h>
@@ -328,6 +329,9 @@ static ssize_t m24lr_read_reg_le(struct m24lr *m24lr, u64 *val,
 	ssize_t ret;
 	__le64 input = 0;
 
+	if (!is_power_of_2(reg_size) || reg_size > 8)
+		return -EINVAL;
+
 	ret = m24lr_read(m24lr, (u8 *)&input, reg_size, reg_addr, false);
 	if (IS_ERR_VALUE(ret))
 		return ret;
@@ -335,22 +339,7 @@ static ssize_t m24lr_read_reg_le(struct m24lr *m24lr, u64 *val,
 	if (ret != reg_size)
 		return -EINVAL;
 
-	switch (reg_size) {
-	case 1:
-		*val = *(u8 *)&input;
-		break;
-	case 2:
-		*val = le16_to_cpu((__le16)input);
-		break;
-	case 4:
-		*val = le32_to_cpu((__le32)input);
-		break;
-	case 8:
-		*val = le64_to_cpu((__le64)input);
-		break;
-	default:
-		return -EINVAL;
-	}
+	*val = le64_to_cpu(input);
 
 	return 0;
 }

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261224-m24lr-endian-fix-212dc2cb4b14

Best regards,
--  
Felix Huang <akafelixab@gmail.com>

