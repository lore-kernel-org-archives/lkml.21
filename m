Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960024;
	b=LEfwo8dFaxP2ATb8+Ykv61sCLDoObXQXKsbYAu6Ws1UuYrLrHMvuiz7fO1zYm20N18dT
	 969v1IXLZXYv5KKko7mr3OnRsFWHgfVGtvVY0gLuG6/Mx1obo154Sh9bOlAiTDxuxFszq
	 q3fPE/3ghreDbnS9U/UpxCFiICkWxH+AWFQXJOSDA2wbd0aiD0LM1WDhhJYOdTvhkHjCa
	 DAfvVIQRFeJXNOFhEKk4u7oMnm5A6pk8peqxEohy3VU50fSI/LumQZWO1ikDbyw3pDlsL
	 slRapT8aSaj5X0Mo3qyRA2CCD1c1A+nJ38FA4KnPvFZ2Eo8sy7ntt6Ui1YgVN1xb46w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mzvxv3kLP94OiBalWCEmhmurpp02pelzYldx5KNJKRk=;
	b=mahZeiya3FooEx19Dp+C2VNc8P55iUq4W2cZtwxTpfe7Y4WDo+qWnT4cxNaIpmJYe9dd
	 /rnPh7uIA1VsjtsgG/sAWOnnpgJ4YEAHU7Gq07saO0/o0zNc0pYLF8ym1XybCiZ8nyeyn
	 YzpzdltYBzT3VwhvnjmIyU3g19n0mF2/qGTq4B3gRL5cNRR7C5DrNywHTWHA1JwUASa/y
	 kiJyFDcwl/jqn572eJoOIHSuFytxYbQgRels+VKYi4F0LBQzLA40p/TVsE0uNryRLzMO4
	 z2mXMW6Yyhkxi+td95wYaZKXv2F8/Cp3Kn/hmRad5GzEYugxftcrzQg+YSt4fGcVYIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fmLFxkBI;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D25DB606A327
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:47:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D25DB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fmLFxkBI
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb606491faso49842205e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795960022; x=1796564822; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mzvxv3kLP94OiBalWCEmhmurpp02pelzYldx5KNJKRk=;
        b=fmLFxkBIYhhrokpLnaGTbzBBxey0IyV6zcSblmVmLjQ4M+bEoRnNwpRSmkiUPg8H4e
         S+sk55nxUieQRif2QbXkgrfjPQhVpTf/VI3H8s3rljuwzLPW71GGQuBuAHsSUKwsUmqp
         cvhxQlBKVYm2/jgZyLWf38ndRsB+kYABvtHCuaEOpI5smL5EACBn3Xn8D0ClwyXs4EEO
         xpR5Aac4XIRTMoCQ2ZH14zxXNYfquWiQo3EiI6wLH9W90/MVNWE3oQDoj3mR2A1zS2qv
         zzXn4xrGLi2cTjWuoSCkDV0+QzbeBRq4akYRjRvcpSLdVR4K2/S5o+yWD3h1xNZUCgVE
         C3tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960022; x=1796564822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mzvxv3kLP94OiBalWCEmhmurpp02pelzYldx5KNJKRk=;
        b=A9feyjuwZlY7uRlzC9ykX4SrHimgvatKp8MWWNCt1P7k6ELKh4ozP/6kmCQvW+yfy2
         XqFbjeFezvdSWayLFfqQ/2oCtQf/xKv2aAP5+7j7THVslOLG82/9S64S2m+cDRIS6wbx
         ACqWKC93yuFQOd+awqbUlbdgNp1wFOClvGtesFYN4TnUMcsC4fGZn4m+O3tdNOz4IRiT
         W1MX5UlWsYFW/hFn166/alSq6lN1FBuvEbyFmesIwncy/iLdoX/wwZ3GkRNYFRHuGPaa
         sHj9IP26RHoYH34+FNwvA5i/WbEdKifVlu/BfkvcW60/RuDe3aSkemOqkXi1nP+/m81K
         54Xw==
X-Forwarded-Encrypted: i=1; AL+hErFg7AuDqFKqlTmg24wU08hytaq8z4tr94w4skd+K7N0YbjgsNjXCwajlPSSeJWpzhjWlBAnkkcu71Zo5Es=@vger.kernel.org
X-Gm-Message-State: APuU4Z81viMmfA8LdOZRryEx+58bWtMjAnfOkQ+ruxO50WS2uMtt8FwM
	grIw7VqAmrsEmULupdsofW/YGM7Q7f5aFHcCH3e44gM8ibHMYF5jRSqz
X-Gm-Gg: AZFdTZf4736KDS7gh75WkCcberFYry8GnymEKDivCYP4hrqUNfDM0FIGMScnD8/esVL
	PLOyO6kTaW+IwSoqNLkiO3tnclzpkGlr5Pg7VsnSRnxDkLo+JQv83QU2bZc5777ZjpAJ6YJ2dfB
	/nnmFWBWTXuMbUjD2GArHt9MO+daU/LWClGGR9NlKsNRIqx8uG1Z50W4KL2eLo3BtmRhnj8N4/r
	8Jw8Lxv5cmpbDr18PrHz+R3H1WalvB1ogoze//DdUhgIVPMM1UlLaAMJ68Dt49GTblLTWCwVUqo
	j3KyjBFtWa/W8zyOiwAGbJ49Qc7+9lB/gXs1jmc58A0chBzxbYwGvFa1Lje08Y1ei/bfWBXr3h/
	WAQLfPGcRJHdljq1LNIdB2zkOffvk7wVU7NnhHstRhMRkeC7HxBiDGh0Eef/jcqJ7MAbV0V9U+i
	oaMbXd1xX0HM1N832otXULyjyHTzjXlTz7oxG7Sl3P/EgZTDXEVFQZL3vGIy4pYC9wT88G/zxY4
	3Xed7blBMV3oBwTNLag5kWaUMtiNgyXbvkrVog+l4Qxt+yKjTtUkUfYFxgefshmN/3nnUqdBrfP
	HrYC3Fyo4MwD2ChsResxF5RjQ7JRjWIMeZlNUnyOXzY5Hc7SOIqAJXmY
X-Received: by 2002:a05:600c:828e:b0:4a7:7f3f:6f8e with SMTP id 5b1f17b1804b1-4bb8878702emr647406115e9.0.1795960022039;
        Sun, 29 Nov 2026 05:47:02 -0800 (PST)
Received: from localhost.localdomain ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865a2sm891116685e9.3.2026.11.29.05.47.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:47:01 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 4/5] usb: typec: ucsi: glink: Wake up the system on connector changes
Date: Sun, 29 Nov 2026 15:44:40 +0200
Message-ID: <20261129134442.579-5-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <20261129134442.579-1-tvlad744@gmail.com>
References: <20261129134442.579-1-tvlad744@gmail.com>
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

Enable wakeup on the device, so that pmic_glink reports the UCSI
notifications as wakeup events: plugging a cable in or out brings the
system out of suspend-to-idle. User space can change it through
power/wakeup.

Jishnu Prakash proposed the same [1], with the event reported from the
callback, which now runs only after the system has resumed.

Link: https://lore.kernel.org/all/20260722-ucsi_glink_wakeup-v2-1-b43dee56df24@oss.qualcomm.com/ [1]
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi_glink.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi/ucsi_glink.c
index 053571027182..a0e28ec715bd 100644
--- a/drivers/usb/typec/ucsi/ucsi_glink.c
+++ b/drivers/usb/typec/ucsi/ucsi_glink.c
@@ -7,6 +7,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/of_device.h>
+#include <linux/pm_wakeup.h>
 #include <linux/property.h>
 #include <linux/soc/qcom/pdr.h>
 #include <linux/usb/typec_mux.h>
@@ -462,6 +463,11 @@ static int pmic_glink_ucsi_probe(struct auxiliary_device *adev,
 		ucsi->port_orientation[port] = desc;
 	}
 
+	/* pmic_glink reports the notifications as wakeup events */
+	ret = devm_device_init_wakeup(dev);
+	if (ret)
+		return ret;
+
 	ucsi->client = devm_pmic_glink_client_alloc(dev, PMIC_GLINK_OWNER_USBC,
 						    pmic_glink_ucsi_callback,
 						    pmic_glink_ucsi_pdr_notify,
