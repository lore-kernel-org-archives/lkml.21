Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420841;
	b=K4DOcDohpqpeICzXZLWmmsr/pAgJ+WrbKT0cU9GIO0J9MtbaoZitsC0yuTJKumlIjo49
	 nYatiAwynetZw05/GOoaP14UM3dnst/XL8WLKiSfW1yRJsoeC9yOTk/Eci0ag8WqkmCVD
	 /CnUtwtBZT63luFWtlNN7XKdcXDGYYHYR2McOeEYVbo/u8Z78wCejoUGuG7VZ8MCN2tfS
	 UU2I5SpNugX/Hgu+bimMHZLetbUblcpcaQXXDKYYbUeMzA3OPcvUxRhnw1c31f/lDYMes
	 syky+WWdRZxr4JaganfDaNPiDI/YO12jI1NuHAzHjmywJ/sqRzyCgFCsTSd02jNGMMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lNHTTsztRWoO1bB2feUsDBvTzU8Y/3VYNCJkZ44mLHI=;
	b=ABAKeH1fuy1vhT3RSLDOecCjtbPJS8ox7xKZAelyTiNUzVSXqJQEXRlQWDNFXH27/luk
	 1QrfYOs8/k+jUa5ef9EwIIHo0AwJWnPz7bapBgvuB818TmspMm/zy/JdY639+LBf+oN8L
	 B9rZDiAzs6ldOAtCcK+NO79vd6y2v4c+65SrJQYOQmWeeJpShAV9Zq4ZuVLbKwli6VSxO
	 8a42Jw48d2KUqWFojwYuySLmonAGG5/jl1OHz6lofvtNZdKBpb+kEDJmvbBl2TjpuuUSn
	 tavt7cHB9AHlwddADkFbfQyP/VG9OpVh2/1M2+ciZxx87eExci1O16v+d4zkRklsAcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ta/0Ml/l";
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BA70606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:47:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BA70606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ta/0Ml/l
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-15ea896ddc8so1891860c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 13:47:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796420840; x=1797025640; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lNHTTsztRWoO1bB2feUsDBvTzU8Y/3VYNCJkZ44mLHI=;
        b=ta/0Ml/lJ4qdOfTer9dhs4aeD/Ov17x+j90L6yCVOujlSSY28mI2UDW0mOQpL1PkmR
         zVk6cz9nSt366bmdC6WpZ6X5wipkWMbe+wxDsyFJS1cnS51uIK37m7eDKIPAMZtNNL1T
         vLvhy/Hye/czM+RX6OdSePlxmDe2EOXnM90i4+bVaqP21CFH4Wa1sJV3pL53Tx9wFm7c
         XFQLKsHfXzkQNjPdCB0LkfjpxGmcFVqRpNQxk/xiILWr0YM4Be31dkaZ3CV4pM+9bsgr
         AjMGE0GOIZ2vX5PlUwqixzBeewjlsTHGRf2WN6FTS3Bfs/6+rxWMMfrR2skik6oYQZoV
         Hrrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796420840; x=1797025640;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lNHTTsztRWoO1bB2feUsDBvTzU8Y/3VYNCJkZ44mLHI=;
        b=m4kvwIJ0SmGT/zgOZZhcBdyiQ4iIE+LcHwH8LCSE7cmWgP9M1oigvL/2fuyaEU0UWU
         FUxeyoRkTGG3HQDzrzceifIKYTaQOslM8O47dGeWVu+uU1hNAjZ1AFHo7QZwC2SmOrbT
         4KpW0pH7cAlby6yBgD7cVUp9lgoVQdvp6FKTBZ3QTofby3AxVAtcJsNVdFrJUX9qKSjo
         HMLWT+i6MHSZzjYqcoRhIdKOrqG8GrhLwXfI3Kio3kenyD5PbefxvW4a47woj9pNV/Bt
         HgYAeO+OyCji/SSrSc+yZL+zY9jDh6nsSyk19XH/BDvEZy7yiBDXaguEBhomkxWJNq+g
         JATw==
X-Forwarded-Encrypted: i=1; AL+hErHM7zf0gpN1sWIENAiHDtUiWzbh3f/UQPLOyntjuRZ2TD3eKmtT/WiY1+Yb9koaaTqcQsMcTjyyqeHJpUk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Tt4T5EYfKFKRPCGohd5A1rI0Ke18U+AZwOUL4olASzDYhEVAF
	1g3s7DTqKnHWNs/Bf9MxBfv2MnCBlrP7JA7XJBBB8BeYLPCLnxxzdQ+c
X-Gm-Gg: AZFdTZfms0zh1QD5eu1aHxLCGusbn3XOueL6EhHbKx3BPIqRQeoWBZJHnMk40rUIN1Z
	cKRYXFlExQgSJdMwrcLH5/EK1GSNQ9nl8fro6Lg61AOCOfQdIGe34fpIgv47l4vVM8t0EU+3RAP
	7KqjxbFMWlgt/CFXh2gX4akaKWY4yku56y233AS8J+VMAYUcmHl443yjWLlRLcISdkCrx23XKrS
	1donruunxtIEfSjVYGZy762kwuzj4ewPH0r0l4tDLfZjztou7JLT5eEnZQliCSk9U797paxUh1D
	2lQpx8EFOcuZRx/oqyUfrb5yQBekcsbepkQR+E4OeBkkWXws/cWcHT/72oDPZG03b/TccyhX8Io
	ysHP97K/XL0sx6V76tqhcIX5CQbykJX5V+rqPaDp9qVpLNAIV1RBj16VsskZQNNNQLJTm/v43oj
	3yVZEVjK9ZxtAzz5GELUbde3s0sSqQjPkFSf6N15eJfzCDgyRM8vYRlU8nYfEFHJmWEcn4FPwZ7
	tzW4RAxxWE93dsClRwCsoEfCQ4Nc5DwHV2AxSDLIi7+AubVudZY9/ZAzVV16Dla4rpHLOLXeHna
	sBZt5AfMZX0oEgpiimmA+FsYgPU2Kbw=
X-Received: by 2002:a05:693c:65d0:b0:387:43db:4d5 with SMTP id 5a478bee46e88-38751fc0860mr3203957eec.2.1796420839347;
        Fri, 04 Dec 2026 13:47:19 -0800 (PST)
Received: from ubuntu ([2804:2728:23b3:7b01:d70d:b61c:7225:876b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5626sm9868998eec.17.2026.12.04.13.47.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 13:47:19 -0800 (PST)
From: =?UTF-8?q?Vin=C3=ADcius=20Bruno?= <vinibruno.dev@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Vaibhav Agarwal <vaibhav.sr@gmail.com>,
	Mark Greer <mgreer@animalcreek.com>,
	Johan Hovold <johan@kernel.org>,
	Alex Elder <elder@kernel.org>,
	greybus-dev@lists.linaro.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Vin=C3=ADcius=20Bruno?= <vinibruno.dev@gmail.com>
Subject: [PATCH] staging: greybus: audio_manager_module: make module attributes read-only
Date: Fri,  4 Dec 2026 18:47:07 -0300
Message-ID: <20261204214707.152059-1-vinibruno.dev@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The name, vid, pid, intf_id, ip_devices and op_devices attributes are
declared with mode 0664, but none of them provides a store() callback.

As a result, the files appear writable to their owner and group, and a
write passes the permission check only to fail with -EIO in
gb_audio_module_attr_store(), since attribute->store is NULL.

Set the mode to 0444 so the permissions reflect that these attributes
are read-only, and writes are rejected up front with -EACCES.

This changes the file mode shown for these attributes, but no attribute
was writable before, so no working userspace interface is lost.

Compile-tested only with W=1; not tested on Greybus hardware.

The commit message was drafted with the help of an AI assistant
(Claude) and reviewed by the author.

Signed-off-by: Vinícius Bruno <vinibruno.dev@gmail.com>
---
 drivers/staging/greybus/audio_manager_module.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/staging/greybus/audio_manager_module.c b/drivers/staging/greybus/audio_manager_module.c
index dc90cc2d2308..ccd8f0bb84fb 100644
--- a/drivers/staging/greybus/audio_manager_module.c
+++ b/drivers/staging/greybus/audio_manager_module.c
@@ -79,7 +79,7 @@ static ssize_t gb_audio_module_name_show(struct gb_audio_manager_module *module,
 }
 
 static struct gb_audio_manager_module_attribute gb_audio_module_name_attribute =
-	__ATTR(name, 0664, gb_audio_module_name_show, NULL);
+	__ATTR(name, 0444, gb_audio_module_name_show, NULL);
 
 static ssize_t gb_audio_module_vid_show(struct gb_audio_manager_module *module,
 					struct gb_audio_manager_module_attribute *attr, char *buf)
@@ -88,7 +88,7 @@ static ssize_t gb_audio_module_vid_show(struct gb_audio_manager_module *module,
 }
 
 static struct gb_audio_manager_module_attribute gb_audio_module_vid_attribute =
-	__ATTR(vid, 0664, gb_audio_module_vid_show, NULL);
+	__ATTR(vid, 0444, gb_audio_module_vid_show, NULL);
 
 static ssize_t gb_audio_module_pid_show(struct gb_audio_manager_module *module,
 					struct gb_audio_manager_module_attribute *attr, char *buf)
@@ -97,7 +97,7 @@ static ssize_t gb_audio_module_pid_show(struct gb_audio_manager_module *module,
 }
 
 static struct gb_audio_manager_module_attribute gb_audio_module_pid_attribute =
-	__ATTR(pid, 0664, gb_audio_module_pid_show, NULL);
+	__ATTR(pid, 0444, gb_audio_module_pid_show, NULL);
 
 static ssize_t gb_audio_module_intf_id_show(struct gb_audio_manager_module *module,
 					    struct gb_audio_manager_module_attribute *attr,
@@ -108,7 +108,7 @@ static ssize_t gb_audio_module_intf_id_show(struct gb_audio_manager_module *modu
 
 static struct gb_audio_manager_module_attribute
 					gb_audio_module_intf_id_attribute =
-	__ATTR(intf_id, 0664, gb_audio_module_intf_id_show, NULL);
+	__ATTR(intf_id, 0444, gb_audio_module_intf_id_show, NULL);
 
 static ssize_t gb_audio_module_ip_devices_show(struct gb_audio_manager_module *module,
 					       struct gb_audio_manager_module_attribute *attr,
@@ -119,7 +119,7 @@ static ssize_t gb_audio_module_ip_devices_show(struct gb_audio_manager_module *m
 
 static struct gb_audio_manager_module_attribute
 					gb_audio_module_ip_devices_attribute =
-	__ATTR(ip_devices, 0664, gb_audio_module_ip_devices_show, NULL);
+	__ATTR(ip_devices, 0444, gb_audio_module_ip_devices_show, NULL);
 
 static ssize_t gb_audio_module_op_devices_show(struct gb_audio_manager_module *module,
 					       struct gb_audio_manager_module_attribute *attr,
@@ -130,7 +130,7 @@ static ssize_t gb_audio_module_op_devices_show(struct gb_audio_manager_module *m
 
 static struct gb_audio_manager_module_attribute
 					gb_audio_module_op_devices_attribute =
-	__ATTR(op_devices, 0664, gb_audio_module_op_devices_show, NULL);
+	__ATTR(op_devices, 0444, gb_audio_module_op_devices_show, NULL);
 
 static struct attribute *gb_audio_module_default_attrs[] = {
 	&gb_audio_module_name_attribute.attr,
-- 
2.53.0

