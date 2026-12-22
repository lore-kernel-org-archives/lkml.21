Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970825;
	b=dFpbiepYHJ5u022DdE0yAu91jx5QQhqiRUtHsi8Xg52t9xTA/fnlkqHqMXinCs2MixRT
	 rDB2BG+Xjzb8deWNOtcWsFZfA8mKjAWymlvIdr77IM5Hp3X4MvEjgUDzmpA85jYZs6Zje
	 XRLpks1k9cZTWPwUX7WcONlqfrp0SlTEdbL8JvjhcBgcaO5wOa05d9zfkY5ZBVIrADIIj
	 RaJ0cx4B1jCZTJVNUY6GOuahsiaH1bCEsSbxrIqYzQPen3Ha1yvWgmYI5WVN8hOlMmppA
	 38MUyMmk5ffingaA4LV7WTWTEjM9vVB7ySCnujiuWFKLzpzZlmkj3jan6iNdtS7ZMZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mHpvCaVSu3fIp4Mgm3kxeCzjOo1/uGYyLK4x14A6qcg=;
	b=UkcnO/eqyCRLzJmdOA7/Tll28SV7+7R92dFerp4z8FYXEhZdNV/D8JNpvnkfSTZH9b5f
	 fB/ZtWcQ20dCB6XsRBgRr++g/erQEm+NXKkfLzmg8uf06E8mPB9O1/1ZfYtgLa+GxKBlz
	 UwLbtt+AWWFUrqBOluy7dvW+hPsszUUKxVaEDeqkwMrAbW/NDCGTZeBkkgZagg8jfrPc2
	 ye9dCNOJ+dm5i5UKzVfssvzsiEhK8rWLgnHUB/MrLvTBngu3u0bNffYkcSkKD7gHf6RuU
	 Bg6d70jrj1fgMU751jeU6F4pCR56PjzmMMKqrMujDX6zVVD8D9e8byvOb6eS/So+jug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NwcQSHR/";
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA538606A33C
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:20:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA538606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NwcQSHR/
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b8e3244f6cso12048807b3.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:20:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970824; x=1798575624; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mHpvCaVSu3fIp4Mgm3kxeCzjOo1/uGYyLK4x14A6qcg=;
        b=NwcQSHR/VvkEy7/unrkLcnEhDEJ0rMLHSCpiCM8T4P0Amaurhj9DVzjL5JYeQYq5fs
         hXa2pKD+tUWKCpnEFuHvFLYF12/tALKpT5C56d54WzYEsVyDS64Ct9Zrkyu68M6Qu8cZ
         1GF8jcSqLXeq2D/y0ZxBhgkA53zXd6stRXgjdGK4VBjcHHMY7oQU4N6SSwXsGpsZg2hq
         ZvRgSupbE4ryWKO40L4oQAhUJCVw7bWMqaXbtfV+lZu195SVlA6c8uIhumMPYIQNrYL6
         A4ATp4OMftGnq8XKXFULsOCAgPpUcmZZlvWoUufGOba0Fgj6yjTAUFkHTNp+wjdzM5uX
         rS1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970824; x=1798575624;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mHpvCaVSu3fIp4Mgm3kxeCzjOo1/uGYyLK4x14A6qcg=;
        b=qJg/7m/vH643aQhHBBLJhrgMIFmbo7FQrG5gpoRLvHzS4x19CumtkvwA5A22c5RXS9
         b9g8E+e73752dUMtBVcuu5wjhmj26ADY48EivDW9KZc4UZnuOx2T4hVCx8hdn35JwJIB
         zdTHI1IpBrbFRqGS2lixl2er0Shrg2WxY+CD8Hn709guOR9ZhJ65+lRiwnKDa2/M8JXr
         LFGDOdCmZuFDbpWbRzvKFCNVUecPO0v5ApsUW0kHmrsxPxybvsDr9H4E1azQaS9JZ5ku
         WqTUs/jPqMjh+mb5EdF2Y29cLf27ccnW6flRR29Jy73VyjPuokOVkkabNqIfbu5XbJ5H
         T5hg==
X-Forwarded-Encrypted: i=1; AL+hErE+BPnOF59BzRATjq6k2xz1QUFa6oNHdKUUHt6whlBZK2eGIOEpvVEU+nY48s3VJ36UU4rRrLCEzwLSXUw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCqU7r/yEdeGA8Azk9L7KznUyKc0pFiHd1WP7jVJLi7dd9fSrw
	5+tfxDfIY8P/U4cRgkMFp9UrXigyncdLCgYUy9HyloFYR2E68B/6sZdu
X-Gm-Gg: AZFdTZdUiIYnRsRgDjSB09pIFPMki5itUDFEUjUyiwjEg9u7MjwsL6ea8jfsGuP+zNS
	xcEmwg/ZV7E8NRMwg4TqC4JNx5hgikkaXBN0/BHnfFQr2CffV3y7cK5yjmjH+3wKRrJvold0lAo
	lOlQfcH5b4I5M7ctmbRpVL7UJ7N3ko3kLeLjh4cixTDB+hmRTvTEHDZBSFU74OvKXNHfHlDxbwv
	ZAp/sFwdQLGddPJtP38Igg+3Nkb3Sgo4FrndISk1/LVQj0ZkqLvLkEUzPnPsn0Sed3LYYR7anG9
	06Yjsl7EbDHY+gOvlICU2dsBjltNvb8CPOs40LqUCd/6eIwwq6n0G4yKAm+03zEoR7hbXL1kGiQ
	Ddn5g/As8hcfkIYlKzaXKUMgxN6NBIqvU1rpaS8Zo5IC6z9hflEeACrDCEgPVT+pSP4EFJDM/VC
	faMWtYDHAg+IedsLyvBndAar3p++N8Bgrj0TdRrLpPxrGdfmkrt0GZHWY0zN3RgvSF7ScKWw2rr
	kSAwmUgLzc25XmSnRr3z+ewZcV+W4v2kxcYpcIPk0c8BrEa0l0uOOVlajD0rn22oC6lTHd7+cbX
	wLyoY3+ieBQpvorETR+sq4PuM5Fg7KTEUL+Louq8Nyrh9AMbVOD2+h0E217jhewNooGPyKoyV05
	XqmTQRmOaMHUf4jutLub2r6GjzJi9B8P1oyvtbGBUTfD3HVrDoRjLUN5pZuzLUQc=
X-Received: by 2002:a05:690c:5c15:b0:8a8:7e5a:dc2f with SMTP id 00721157ae682-8b9192d4035mr9082247b3.12.1797970823910;
        Tue, 22 Dec 2026 12:20:23 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b92603ade3sm3619807b3.14.2026.12.22.12.20.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:20:21 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:20:20 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:16 -0500
Subject: [PATCH 5/5] drm/radeon: free saved ring contents with kvfree()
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
Message-Id: <20261222-b4-radeon-fixes-v1-5-874970a1e56d@gmail.com>
References: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
In-Reply-To: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Dave Airlie <airlied@redhat.com>, Wu Hoi Pok <wuhoipok@gmail.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1149; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=dspmvxJl/UwvccYpdJH9pn4KfyAaNBh70NgOqZkSibM=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1btdY+X/sXmiWyDn73aelt1/UC+mL/ul7vLPU6N7Td
 28fqTev7ZjIwiDGxWAppsgSt16RZVbbjqU+p6V/wcxhZQIZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkCGjhEDF6cATHXIDkaG2dEr9ofuuvfuZXbtld9qkduz39xQvVb29K1DaMceu6hoO0aGZcwXWDO
 6441OaXzaY93w9/GJufKLnkV9MJjb9eJbV2kDHwA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

radeon_ring_backup() allocates the copy of a ring's commands with
kvmalloc(), and radeon_ring_restore() frees it with kvfree(). When the
reset itself fails, radeon_gpu_reset() skips the restore and frees the
copy with kfree(), which is wrong if it came from vmalloc(). The GFX
ring is 1 MB, so the copy can be large enough for that.

Found by reading the code; I have not seen the reset fail.

Fixes: e5a5fd4df21b ("drm/radeon: Use drm_malloc_ab instead of kmalloc_array")
Cc: stable@vger.kernel.org
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/radeon/radeon_device.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/radeon/radeon_device.c b/drivers/gpu/drm/radeon/radeon_device.c
index 9e4dc4531c90..3bd9fe3ea2f0 100644
--- a/drivers/gpu/drm/radeon/radeon_device.c
+++ b/drivers/gpu/drm/radeon/radeon_device.c
@@ -1806,7 +1806,7 @@ int radeon_gpu_reset(struct radeon_device *rdev)
 					    ring_sizes[i], ring_data[i]);
 		} else {
 			radeon_fence_driver_force_completion(rdev, i);
-			kfree(ring_data[i]);
+			kvfree(ring_data[i]);
 		}
 	}
 

-- 
2.56.1

