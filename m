Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798068000;
	b=2CRtzG6iH5xvmk7p3UvmyrKXMrkYytE0J/2BCy0GxeSVY6sQvPLxOUO590B18Xz6uS8n
	 aFygcpOXu8gqqd3mzeFKeYWbYYJVCx/niu1FR8LlD452EkGa7bQMcYdOjRT8Fd4+05S6x
	 VVoH4vk8/hlcfuLSRwUt4TWe2wrxRQXgbGCqZFs+wi7P9dtBIHy7SvzeLqN7h76/qZ1eL
	 hHIYkhMCtFTqHRfjIODc1p8AyeP/BXeuf5Ecg/8P3G8tuyO35U0+TlfgBBrvgSMS/+d2S
	 Lnkt15uLQYjNgKB1gT6YUXZqvFl9ojWOv5n1bfPPyj9JglDTqDE3j/wzxy/E0dN5Q6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798068000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Iaz+KPlerRzsd0hlcPWWr+HnypZocCQAaRZiHGHBU8A=;
	b=oegnaTkKrkgNrav2HgP5tSoo9zgAGRehSTa+T80AdUb39Mo0hHEzhgMukkH6Ak+v2FcJ
	 mKCEBIsUe72a+c2DqADyMChjWsV5ajqh7EaG8y/BxymYOJVpvNm0WOK84E716RXWLXjgN
	 oefV2EAHoyMv1H9oJG7B0bXxbDwz6rWHo33wAP8DjIQ4yeEdw/XqQhpxMxP46TYcpewWD
	 F/hfphYz9X2uSGJpj7Yz+Df4mxHDl2sqzS32XssV+RevzX7QAHF8DrOhE4TD6TKyQVNCA
	 i1W24nk1kEWM3DpeXhI0MsRBVdWSJnj8tXKu9L2aUcpqbym6uSo+rXNAYHKF6yBHUfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VnbfyjV8;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B8F606A680
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21B8F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VnbfyjV8
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so9593945e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 15:19:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798067998; x=1798672798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iaz+KPlerRzsd0hlcPWWr+HnypZocCQAaRZiHGHBU8A=;
        b=VnbfyjV8JvPCpWnCr+kd3K+Vve+TEbQvfWkVdgEykH5dxfsMllUec1UwDGlVe3uOaT
         3tWRqBFLF4ltpwdUMeq5W313M7vPXX7sDLgaOaues1uKgHu6PkJ9enAMSotlaIIx6xX+
         kb65O/ufQhYgzMATHQF9aPp5AP3VidADgsw+TGpB/6BbiKrH0j9qJrV5d1tTWCmbZ06L
         LkDTSJJNaVf6047qldnHGUZwsJRjBbV/L5f3icwElkhyKsAu0fViNsdyi6vPF9qXAlTQ
         G/RHlEZavOhV5ENZK97x8e4mkPRjpHqIO2v3GiJoLTvoLtra/qZr4/AKa8NodBw+JEGw
         tYgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798067998; x=1798672798;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Iaz+KPlerRzsd0hlcPWWr+HnypZocCQAaRZiHGHBU8A=;
        b=PYIGPGu9DEoGjKXanKWuZVsZHbBo2LIdwy8iU0nwyzIMfnCzq1sksNEPVeiBYI9sSm
         MV8SK9Qxpjjn+l7Pl63fxl3013UANXvugbF2yIkjCaB8ocsPfz1Ffa+qMpmV3I+RThc3
         d0WqMuuN369JlSS2tKRQ2wcLXLok2tLkQRsqw+xOinxIXP/3BFVa64DsQEw8SbZiPusJ
         Srs5pomqnxSkMwAALT/EFuaGpuKvcodbjyfTrS1KeobaHXRSI9GOL+zt1GkbkVJ5zCqH
         Ok83nF7lITDO4+s7thcAzKkKsxFkiAf4UoTVKtXL0fnvawh6vexPyGkDEMLERjlClPB8
         lODg==
X-Forwarded-Encrypted: i=1; AL+hErEhfOAbGokJQZFbNjIGcfNg516QL6liGm0TSa51dB6CGgcvX6D94u9QgNwE0wlRFy3kl35vCsD4JduoQDU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEZnTGE/3jsKVL98Q2n79AZNfogCAvtK0ZSMFyD9182JWiP1JL
	4a9JzwRDU1mjl8d0/Zxe3yWnbs7G5q5Kxu4hhCvqw1Qv+5MC9fVrt1keV+OfUg6Oic0=
X-Gm-Gg: AZFdTZc50aAOnV8xfjGuOm86yCxVusVc8fI/peYdbfwHdn5n+g+fE4BDaCMtP4fnVJ9
	Qo8haDz7rhX32MSPlZ3Q66sBe9vgXnXL5VOoK+XE71aDISiyyfxqg0JqCoRzl/V6YEosg2bG6Wx
	PVBkz9dmtgPqZI2gztxoMO+cJqTJ4M1b69FR/0jCvqZNvDOKZdZhhiCSM1HrW3xOOPgwF4PvjCd
	zcNAfSOd6ae/HTXQWkqkK5PewJDAloC8o18Ok5IGxVgliWxl+kTNGOHQgx9UCJ6Xzc++I1UxY67
	LqNwvvdXHubM69XIDyeQF8KWuHPiIohWYNdcWfw09fd4pXwTJZSVGA6Z8ExX0hgAAI3/4EtwqgR
	XsRDPYF2Qf49X/+p4l+CPNbuzajR/kpMTbP8s3N3O1i35vwhlxchNfKLbSdeGVLXpaYjlrxJwx0
	sKGI977lu9pLIiRSirYfGyufAKBqEC4eJ5HyJh5hg81RYq+Hwus3RPLfJIjewKPBv1u4ByQ9cjO
	jSTI4lpHMnUg0rcWfcgCOJDXaYnpcG/mn6FoEJkk1BcF48MYsgnaIGOzoZoL6Mhe4fIIoNhcoZE
	LpbFbejXPONMwuyllatilf/TZLMtwqoptOVOPpAX5taK+cPXwuaYJYn4ounuo6j1VzKdcjglKd0
	erJFAzCtxaQ/ONJRdl93HkABSQNNns6gwSNM=
X-Received: by 2002:a05:600c:46c9:b0:4bd:c706:71c6 with SMTP id 5b1f17b1804b1-4bdcf895a1dmr134436125e9.7.1798067998567;
        Wed, 23 Dec 2026 15:19:58 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:25d9:b2fb:d7c2:3701:7c9e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm33882911f8f.57.2026.12.23.15.19.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 15:19:57 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org
Cc: ilpo.jarvinen@linux.intel.com,
	dmitry.torokhov@gmail.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 3/3] platform/x86: x86-android-tablets: Add Yoga Book audio GPIOs
Date: Thu, 24 Dec 2026 00:19:45 +0100
Message-ID: <20261223231945.1332841-4-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223231945.1332841-1-mauriziocasciano7@gmail.com>
References: <20261223231945.1332841-1-mauriziocasciano7@gmail.com>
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

The Yoga Book YB1-X91F/L uses two GPIOs provided by the RT5677 codec
itself. GPIO2 enables the second speaker amplifier and GPIO4 enables the
headphone path, but ACPI does not map either signal.

Describe both controls with a software node attached to the codec
device. The same node identifies the RT5677 GPIO provider, allowing the
Yoga Book ASoC machine driver to request the controls by function name.
Reprobe the codec after adding the node so the provider is initialized
with the new fwnode before the machine driver requests the descriptors.
Attach and remove the node with the tablet description lifetime.

OpenAI Codex assisted with the original patch.

Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Link: https://lore.kernel.org/platform-driver-x86/apLZF6b3F39z6bUc@google.com/
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 .../platform/x86/x86-android-tablets/lenovo.c | 61 +++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/drivers/platform/x86/x86-android-tablets/lenovo.c b/drivers/platform/x86/x86-android-tablets/lenovo.c
index 5cc7699..a5fee35 100644
--- a/drivers/platform/x86/x86-android-tablets/lenovo.c
+++ b/drivers/platform/x86/x86-android-tablets/lenovo.c
@@ -131,9 +131,26 @@ static const struct software_node lenovo_yb1_x91_drv2604_1_node = {
 	.properties = lenovo_yb1_x91_drv2604_1_props,
 };
 
+static const struct software_node lenovo_yb1_x91_rt5677_node;
+
+static const struct property_entry lenovo_yb1_x91_rt5677_props[] = {
+	/* GPIO2 drives the second speaker amp; GPIO4 drives headphones. */
+	PROPERTY_ENTRY_GPIO("speaker-enable2-gpios",
+			    &lenovo_yb1_x91_rt5677_node, 2, GPIO_ACTIVE_HIGH),
+	PROPERTY_ENTRY_GPIO("headphone-enable-gpios",
+			    &lenovo_yb1_x91_rt5677_node, 4, GPIO_ACTIVE_HIGH),
+	{ }
+};
+
+static const struct software_node lenovo_yb1_x91_rt5677_node = {
+	.name = "rt5677",
+	.properties = lenovo_yb1_x91_rt5677_props,
+};
+
 static const struct software_node *lenovo_yb1_x91_swnodes[] = {
 	&lenovo_yb1_x91_drv2604_0_node,
 	&lenovo_yb1_x91_drv2604_1_node,
+	&lenovo_yb1_x91_rt5677_node,
 	NULL
 };
 
@@ -340,11 +357,53 @@ static const struct x86_i2c_client_info lenovo_yogabook_x91_i2c_clients[] __init
 	},
 };
 
+#define YB1_X91_RT5677_DEVICE "i2c-10EC5677:00"
 #define YB1_X91_DRV2604_0_DEVICE "i2c-DRV2604:00"
 #define YB1_X91_DRV2604_1_DEVICE "i2c-DRV2604:01"
 
+static struct device *lenovo_yb1_x91_rt5677_dev;
 static struct device *lenovo_yb1_x91_drv2604_devs[2];
 
+static void lenovo_yb1_x91_add_audio_props(struct device *dev)
+{
+	struct device *codec_dev;
+	int ret;
+
+	codec_dev = bus_find_device_by_name(&i2c_bus_type, NULL,
+					    YB1_X91_RT5677_DEVICE);
+	if (!codec_dev) {
+		dev_warn(dev, "cannot find %s, audio will be unavailable\n",
+			 YB1_X91_RT5677_DEVICE);
+		return;
+	}
+
+	ret = device_add_software_node(codec_dev, &lenovo_yb1_x91_rt5677_node);
+	if (ret) {
+		put_device(codec_dev);
+		dev_warn(dev, "failed to add properties to %s: %d\n",
+			 YB1_X91_RT5677_DEVICE, ret);
+		return;
+	}
+
+	/* Ensure the codec GPIO provider is initialized with the new fwnode. */
+	ret = device_reprobe(codec_dev);
+	if (ret)
+		dev_warn(dev, "failed to reprobe %s: %d\n",
+			 YB1_X91_RT5677_DEVICE, ret);
+
+	lenovo_yb1_x91_rt5677_dev = codec_dev;
+}
+
+static void lenovo_yb1_x91_remove_audio_props(void)
+{
+	if (!lenovo_yb1_x91_rt5677_dev)
+		return;
+
+	device_remove_software_node(lenovo_yb1_x91_rt5677_dev);
+	put_device(lenovo_yb1_x91_rt5677_dev);
+	lenovo_yb1_x91_rt5677_dev = NULL;
+}
+
 static void lenovo_yb1_x91_add_haptics_props(struct device *dev, int index,
 					     const char *name)
 {
@@ -387,6 +446,7 @@ static void lenovo_yb1_x91_remove_haptics_props(int index)
 
 static int __init lenovo_yb1_x91_init(struct device *dev)
 {
+	lenovo_yb1_x91_add_audio_props(dev);
 	lenovo_yb1_x91_add_haptics_props(dev, 0, YB1_X91_DRV2604_0_DEVICE);
 	lenovo_yb1_x91_add_haptics_props(dev, 1, YB1_X91_DRV2604_1_DEVICE);
 
@@ -397,6 +457,7 @@ static void lenovo_yb1_x91_exit(void)
 {
 	lenovo_yb1_x91_remove_haptics_props(1);
 	lenovo_yb1_x91_remove_haptics_props(0);
+	lenovo_yb1_x91_remove_audio_props();
 }
 
 const struct x86_dev_info lenovo_yogabook_x91_info __initconst = {
