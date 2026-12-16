Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429947;
	b=j9PASmg1zs5A2aXEinLFBouv+WJYmhzNwA4vUHmlNMj+mPghaw4DvISVDqwtbDZbXM9a
	 GE8m6TmwaznbdZlpp4KmwEPeRigJnmEryFVxKR1II2lLi/ZVJN9+LGNl/AU0rnrwr9lZB
	 ciEoq306M0Qtyj4ctcaWDSF++hvQ1x5TEzZq62CG8wOCDqLgBeleeianY1jYDOpWr4cF+
	 OYkZwGQHthv/2VSZd2sAuj3Y2rN5vxgRYL9YR/gEGUj8DZzvLcHc/Py3CpYHYP7yctcLs
	 RcE7PqDv/kW6tc0DdGeSscqKPKPY/PCVWwctHni0/FWTKv9QB0KE2f0zQIfivuBQYJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k9LX6hFqUKyALAFBZ4vppf9MXWidMOvhldQIok7KgcU=;
	b=wqB2Rt3F/L0vePHJNvWZqasx7F3yJH7/MirU7itsbtBN4TQCdnKrV/yTSNzRHJIS4xMu
	 r/a146S9zuGtOG18cr8ig1ndg6t7O0bEBaMFKPd6gbYhC5026U3wGBTmQmVTBnE7RvI/K
	 hl5H6wCt1kf6BVu6eMAB3yLaKBpvJYa8Nb3q+UKAst1zSOy0GWvSP55kGlz1/nmsO66OR
	 9Sv88vzwG230FJLS2AexMUpmb2spnHh4BuDLivV99ZNbvuzHoVqpZKleAuwEK5UVDwDyD
	 ZN/Yj+6IdoQSM7rfCd0tQs/DrycPTlqMpsQ2mes6PwtytM0aptFakOE4oYfhtKIT6rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jl8pMk3e;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7D7460A3818
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7D7460A3818
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jl8pMk3e
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-7215fde316dso250639eaf.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:05:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429946; x=1798034746; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k9LX6hFqUKyALAFBZ4vppf9MXWidMOvhldQIok7KgcU=;
        b=jl8pMk3evEukq5dTR7TQOBfVx1pbW2u6pYg4DVHiSJXSGX11Jd+fE7df66mebaYbEG
         YK7Ny1xAdM5G1fA/nEyU4cG72iOMALUj7pMw30ctuin5EsngdF50uIT3Vi4rQ3XEIqnP
         DWQmkmARiGOuF8ldgEp9BvsMayxnu8XhxYol05Y2g25oTi2BC1UgB4Z82u6+4NIgKmQ0
         Af/f0+Nl2IJHkkLT7KlZbQ3J5HxeciXmjoXyR2kYFK08rwzewXXg7dhUHnffbDknJs/4
         a2mr9JawclOHgomw2zBNP5fcESV4fyFRlzQQ61flWGx6ELyh3hR4QqhejMrYsFkR5YAp
         xVrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429946; x=1798034746;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k9LX6hFqUKyALAFBZ4vppf9MXWidMOvhldQIok7KgcU=;
        b=FvFNZln3r6cwYyLPL6r1cytDwuQiO9oYoop7ZK613fNAVtj/r5pkJVbBsVGD+cjCfc
         9p6LAYCdx6EnYvOb67zbZyLDhsijP4hcE38pOeg3T+N7IGFuETKPOM6VXzrpnndgEjN0
         +G5KcNZML8nDg3r5YrPEwZZCxoRMlzaW9ENoNIce3nitfEk3aspsCxD6wPT3qmM+pyLs
         Cb3xcBjO244To2XeTYfu6sIG/5Eu85+2f+WktZUssOHqa02EPRPTwxYDAGG9iSEcH+ez
         gyzUYV/SBlPREw57twY43ejUDt9O1pFE0ODGSwdLQ0JLwjvMarcd4TbjvMVbEcNrJrtv
         Zu0Q==
X-Forwarded-Encrypted: i=1; AL+hErH4+m60BviwPmMsqE0rDapJvDtbubTsTOwrM+Rs+EJYukTKGucELmpzArboU2xkYqkzdMUjhDc3n4szNXw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0t6JP9n0pgTpTg3/joUkxdKsOMxceP99IcKjIWh+C1581lrQj
	SdyWHhZe3v9XSG/cTtQqb+1DTI5mAMr1GhELL0ItluzHanTxCnkSrOJm
X-Gm-Gg: AZFdTZddZCiCyRAAOyHNK9rl7u6f84QItZ6V6/1YKvqg1YP6jK2W/f83AZ8nJo20YcE
	oDg/MGMrWBIdmJS161o0gMJ3KMvMZ37MTpVdmiOQ7C9eEgw1gtlN1FsX+gb5UxRVBiFtyJaFTRd
	ucgD6h5xyzIEmVMUJrI2g7vI1wDKotkRVubTOUEeBd3emF6etYfpvboWJvejhceRP+6v3nm2Pzu
	AtQ/T+B9Pea7+We8g28ozSmHEEiiL1vD2Jsk6KugCy+qNukjcsLTRJ/NnAPmYkknJ8IZS/jicGa
	DwcwEqN3WKWK131UCx8ogVhcPYgPZbj+ziFzwxk1JfUzXFS5b/syyOx45k5Dezgg+Xv8BGbWSa/
	dCFIjIeAvOnIRmDYub3sVXq2VOe2BEJ/qN+QhoZGFeqOSKoRpl+Hn/vTiev8yPre9J0snQPYAi4
	sDw9kXEvl/91uVOfjpbb8feT/Wb+3EbdR5198eRbXUkfTYunH91N3ziS2sK6xiPT8rbucNNSsPd
	oLn2jNrBZNZRln7IerZ+EjpAqBQ+lti7hYzAnBd1lw3Z1cVV6ecIXPfMI7hRFfTufJpOksPN0i9
	WxMNPfBvIY9V+3K3ylkCI62dEhD9LuK8dnJDLR8N7QF1MMiTXbZ4LOmALRliIzFjvQM=
X-Received: by 2002:a05:6820:2309:b0:71a:e798:d31a with SMTP id 006d021491bc7-71ff149a67dmr1753762eaf.18.1797429945788;
        Wed, 16 Dec 2026 06:05:45 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596142c8csm5593319a34.7.2026.12.16.06.05.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:05:45 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v5 16/22] ALSA: mixer_audient: Add a step size to integer controls
Date: Wed, 16 Dec 2026 08:05:03 -0600
Message-ID: <20261216140510.908450-17-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216140510.908450-1-mrwillporter@gmail.com>
References: <20261216140510.908450-1-mrwillporter@gmail.com>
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

The iD14 level controls use s16 values in 1/256 dB. Expose them in
1 dB steps, matching the volume knob's adjustment. Let a control type
give a step size: the control then counts steps from the minimum, as
the generic USB mixer does with the RANGE resolution. A device value
between two steps reads as the nearest step, clamped to the maximum.
Types without a step size keep the device value.

Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 57 ++++++++++++++++++++++++++++++---------
 1 file changed, 45 insertions(+), 12 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 56a9b9c04b369..0e0c3f3c052cd 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -53,6 +53,7 @@ static const struct snd_audient_ctrl_type {
 		long integer;
 	} max;		/* for booleans holds physical int value for true */
 	u32 init;	/* hardware and cache are initialized to this value */
+	unsigned int res;	/* integers: device units per step, 0 = raw value */
 	const unsigned int *tlv;
 	u8 unit;
 	u8 sel;
@@ -418,6 +419,41 @@ static int snd_ctl_audient_boolean_set(struct snd_kcontrol *kctl,
 	return changed;
 }
 
+/*
+ * With a step size (res), an integer control counts steps from min:
+ * 0 ... (max - min) / res. Without one it shows the device value.
+ */
+static inline long
+snd_audient_int_max(const struct snd_audient_ctrl_type *ctype)
+{
+	return ctype->res ? (ctype->max.integer - ctype->min.integer) / ctype->res
+			  : ctype->max.integer;
+}
+
+static inline long
+snd_audient_int_min(const struct snd_audient_ctrl_type *ctype)
+{
+	return ctype->res ? 0 : ctype->min.integer;
+}
+
+static long snd_audient_int_to_ctl(const struct snd_audient_ctrl_type *ctype,
+				   long val)
+{
+	val = clamp(val, ctype->min.integer, ctype->max.integer);
+	if (!ctype->res)
+		return val;
+
+	/* round a device value between two steps to the nearest one */
+	return min(DIV_ROUND_CLOSEST(val - ctype->min.integer, (long)ctype->res),
+		   snd_audient_int_max(ctype));
+}
+
+static inline long
+snd_audient_int_from_ctl(const struct snd_audient_ctrl_type *ctype, long val)
+{
+	return ctype->res ? ctype->min.integer + val * ctype->res : val;
+}
+
 static int snd_ctl_audient_integer_get(struct snd_kcontrol *kctl,
 				   struct snd_ctl_elem_value *ctl_val)
 {
@@ -448,17 +484,12 @@ static int snd_ctl_audient_integer_get(struct snd_kcontrol *kctl,
 		else if (ret < 0)
 			return ret;
 
-		if (val < ctype->min.integer)
-			val = ctype->min.integer;
-
-		if (val > ctype->max.integer)
-			val = ctype->max.integer;
-
-		ctl_val->value.integer.value[i] = val;
+		ctl_val->value.integer.value[i] =
+			snd_audient_int_to_ctl(ctype, val);
 	}
 
 	for (; i < nchan; i++)
-		ctl_val->value.integer.value[i] = ctype->min.integer;
+		ctl_val->value.integer.value[i] = snd_audient_int_min(ctype);
 
 	return 0;
 }
@@ -480,7 +511,8 @@ static int snd_ctl_audient_integer_set(struct snd_kcontrol *kctl,
 	for (i = 0; i < hwchan; i++) {
 		long val = ctl_val->value.integer.value[i];
 
-		if ((val < ctype->min.integer) || (val > ctype->max.integer))
+		if (val < snd_audient_int_min(ctype) ||
+		    val > snd_audient_int_max(ctype))
 			return -EINVAL;
 	}
 
@@ -491,7 +523,8 @@ static int snd_ctl_audient_integer_set(struct snd_kcontrol *kctl,
 	guard(mutex)(&mixer->lock);
 
 	for (i = 0; i < hwchan; i++) {
-		s32 val = ctl_val->value.integer.value[i];
+		s32 val = snd_audient_int_from_ctl(ctype,
+						   ctl_val->value.integer.value[i]);
 		int ret;
 
 		ret = snd_audient_raw_set_one(elem, ctype, base + i, val,
@@ -519,8 +552,8 @@ static int snd_ctl_audient_info(struct snd_kcontrol *kctl,
 		uinfo->value.integer.min = 0;
 		uinfo->value.integer.max = 1;
 	} else {
-		uinfo->value.integer.min = ctype->min.integer;
-		uinfo->value.integer.max = ctype->max.integer;
+		uinfo->value.integer.min = snd_audient_int_min(ctype);
+		uinfo->value.integer.max = snd_audient_int_max(ctype);
 	}
 
 	return 0;
-- 
2.47.3

