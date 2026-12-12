Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797084144;
	b=fL4BeC4B9iVRzHm5XEUFr5ue4C1Q+Y8FzKkfgCvaRJY8ZYURqP1qLUQKu7IRQTlBpjaj
	 +FvLscy3tKmaOcichicBPvp8av/YAnqSwL1rFMK/CwDYKLqHOiHcxlbXT3geb0ZArZ9Gz
	 cKvdAN0B3L2fry8RHILhy7fGnGgdRao+9tymdXYOqAA8hFJZXKAwBXIXqCjAiSn4+8w6t
	 t5djmv1nDpN8kKFSS9gWS1OtIfsieCQU7fIMm/4RGib0gJaDtG2hns5ri61sidtehWTSP
	 zroQE1wodeZ7BYiavG45FIrsMobsz+3kfqn3gCc0j5bgpeeYtqydVYQuuv0kiKRtg/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=88+QYQMVBxF8VnRYlra4a/hrmCeXjAFMwUOrZFm39Ek=;
	b=E/Shk2ksNSzu4+24xXjR1OHFDVC2tpc6pEPk9KkDKn7XVuQBYfROq8vcgLswbWNMWI5/
	 VIrBiONZMjCDy0g9wV9tYcrT80hnmmdcOZ2s6yBNHofBjmMLx5/z2I3AwtBwgbEw1pzMI
	 C8BMWN5JSBNIRgoLfVeveBZ6Sa0duD5uRlaV4BYQO2hmKdJEkBnGz7i4uJsxPStKLp0Ad
	 8gWg+UKlM3DOM38xBr9M2BF+2pIJMRUNLyi1u00NT3SxLOaY5xcO1iGXFor2ENANLbFhE
	 kXKc9umr5ML/opQLxV/+/Q9SEvORcNxPT+OwLOT1HzcjxSgk3W4H9m+R2DXr9ludZkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zVRsZ7Cd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED73606A32C
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ED73606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zVRsZ7Cd
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b5f67966adso16415467b3.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:02:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797084143; cv=none;
        d=google.com; s=arc-20260327;
        b=lPoTagSPWGuUfBpUe7SoaycSk+hPPTsgOLvlQohzsfNxM4Exk/AtpkBU4ui6Vgvf0r
         15/3n79PPNEutj+Vi1fsJwhYrxGqOXKZ0L4dJhKAwb0RzZyFxfHJpLSZwxGkr6spiZ/h
         PHv8Tslr82gDAoF+4xbEqU1URVrlDev21XTDjOTdj3LuMbGVsdgkKT8AaNdii2+Rf8yy
         ros9RKlYAM0/0cM1n8Sq1gednsxgMRiXKHKk5MxyRrsjKz0H53ZEIEhfmqvRgBPApegV
         u1TytGMiEiC2kdcGG/OYIbF9thCyTNIJFsyb78vxh+5s7CVQLksyoEYfhcQSZCK4f7zJ
         oDOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=88+QYQMVBxF8VnRYlra4a/hrmCeXjAFMwUOrZFm39Ek=;
        fh=aKA3/gUt1T2+zuSNJYRD8RDg8TItqXrivODELgvX0Bs=;
        b=F1omUGoSnHt4ZjiuaN+dvhoMdZ4ai5cvaR+MUb64jp3+7UtQNK1gD0BhAorBVmkTna
         gGBFHonUo36fpLxypdBiH+7b7Z4PkwMDk5QOg2RgNjph6W47Q913fOqkA7iy7+473Rr6
         XHthbjiaCnqi4uOKkDk2s0dZ74H9CCjiB8JHSVwavRRUNFFyIkDDN5hbPNvhZKKz07lw
         GpLA/iVFjUlNYJmTOQY3WCDtA4g9joWJVhIx5Di+4pF+cVONFUKfeZuW+2/Acb6kgVjb
         gSkO/sDZ1p1KaL1K2Hec8S8ZxhiaCcMv5pEL6tmWERWjlCZ20DJzV4bD6psGNoQ5FMid
         q6rQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797084143; x=1797688943; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=88+QYQMVBxF8VnRYlra4a/hrmCeXjAFMwUOrZFm39Ek=;
        b=zVRsZ7CdsunkR8WwqZOTj8Al+MGniZLb3zMMEt8AvAUv3OQPaFmEuOxhOEd77zi362
         pi/1Ul9lSbm2Q6kSDbPTlx2YRVuZ4jRUgGGoYkWl1I+tvdSBXLRERVRTZSEr7BBGpSAa
         VvWJKufF9G9kjXLuzDgIX3sja7PTkhbzZbI5ldOiONVqYY+rwnH/+wzgZEZY5MnOjiLW
         9niLHLg5Z73jdFaQ3RpdrFCQYbBHopSFAMqElBZxwicGLtbKoOyoq4BNrFKejT2aNaOA
         549+jUgRFVp4Z0QhJwwSXROSaPpd2dRIkWGwysCxIS18SfHB9na+BkRIFIODQOc5KLuo
         iMew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797084143; x=1797688943;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=88+QYQMVBxF8VnRYlra4a/hrmCeXjAFMwUOrZFm39Ek=;
        b=ZGsAZWjBnHy7pUb+DfeWy5XQxfDoEnuYqdQjS6V3rc14B6dacQ3p8dohQTqdVm6Oxu
         O3gvDIPed0pY8s4hZ3B1jI/WHwA/poQPgO747b2ApIVMRwionNhxeFKx3u58uE/k1dZQ
         lVLX4zkTqaRPuqrNm5eAUKsd9/oLK47FNpEO0Si1LlVOhwubJA3Q0It4iRNx+Zdyf842
         QgaQEwwrMMHK/Yd6lIVdbPwUdp5fcPnLifBBJQknsnEpby+o8o2PHP/qy02vXx7H1q4O
         NFYcTs+6rEz662u+xCLEwW6W27xRQBVGBN+HogWFR9+6AQCwAHSNKuLv/fdp26UrllaI
         AhGw==
X-Forwarded-Encrypted: i=1; AL+hErHzDE98RyxfNJNau+AUl83ADQU/qIo7n+2PUeIpcX7Ggbh+/d0FHC+Irq5Q3ZJGigNuG8GTdCU7w8k3gmc=@vger.kernel.org
X-Gm-Message-State: AB4q+uElS02hIRid+BQemKxTtUYojyGhQDlnpG5wYNNQZk1rNul4g3hP
	R/NqIZRR3YBIZymLNeTDwaqMykLMd/GJXlba+mcqqsoaD76hRluAz6LcX/cVgiD6LPQVZDJ5k3S
	8E5bqWRzbGViwlw28MUgEi5yZmi+oEEs=
X-Gm-Gg: AZFdTZeGLSx/vWZDVNMoJZ/a+WIbj0yPoVt43bfi3+EePp/Rc78peOPPSwALgDanJo4
	dqE4CNS6iJGQDvHvYboi6shjIK5fnupUalQ+EtLwczqTSl4nhIhN14UvCA+NCNxxdc3/OxPhfz6
	NRFzI6ISq12Yx4G0LzM214fMj8s2S/Sxaw+RRXw5QeWlNkxk0oe1Kym1sX30ydMab+6Unsoyncl
	fQz5UM/dosgBBtELMNv4XMmEg5UuLw9YC1r4ZTJzq5vHUxEm4Wgv+62+SZbv6FMwHzb0+dWsYlN
	mUkTEYr5j+eBj2NhlqVSOK8eOY2j6RTwOMwTPMLqzpHhH9NAjdCM8x6kmF5ecDyRG30JhroU9ud
	WjHhyz0uTTizZfTRM3CN+echuokEARXZC4fGUh94=
X-Received: by 2002:a05:690c:348a:b0:8b3:5b88:a21e with SMTP id
 00721157ae682-8b77781fef0mr3437207b3.31.1797084142944; Sat, 12 Dec 2026
 06:02:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-pvr-unmap-all-loop-v2-1-e1a86e3d491e@gmail.com>
In-Reply-To: <20261212-pvr-unmap-all-loop-v2-1-e1a86e3d491e@gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 12 Dec 2026 23:02:12 +0900
X-Gm-Features: Aa3M54oUXo4NBUJUyG67hklUZI14j40b58XhGuI_SBXrPNY3QoyygQQq_BUDGMs
Message-ID: <CAKbEznsmp3MfRkjtE1GMUBPBTxAKgb3yptd+ENM1h4b-u4w9HQ@mail.gmail.com>
Subject: Re: [PATCH v2] drm/imagination: Don't retry a failed unmap in pvr_vm_unmap_all()
To: Alessio Belle <alessio.belle@imgtec.com>, 
	Luigi Santivetti <luigi.santivetti@imgtec.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Matt Coster <opensource@mtcoster.net>, Brendan King <Brendan.King@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
	stable@vger.kernel.org, Alexandru Dadu <alexandru.dadu@imgtec.com>
Content-Type: text/plain; charset="UTF-8"

Sashiko's review raised two points.

Point 1 (L1/L0 table leak) is the TODO we agreed on, so I'd leave it as is.

Point 2 (GPU DMA UAF) is new with this patch: after a failed unmap, the SW
cleanup drops the GEM reference while the PTEs are still live, so the pages
could be freed under the GPU.

A proper fix (an unmap that cannot fail) looks hard, and I don't know how
long it would take. Until then, I think we have to accept one of these two
on failure:
 - keep the VA and GEM ref as v1 did: no UAF, but a leak, or
 - free in SW as v2 does: less leak, but a possible UAF.

I believe either is better than the hang we have today. Which would you
prefer?
