Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798208;
	b=r5nn6S/wRPiNJy2GHyqmF87pkySwNziGoQzDVYyNhemgz3B5YgYUEsUKqpPpVlz9mPiC
	 muUPsN/V8PyT6SNG7CoBGeQoU2+ATcFC9bfeE/ROrVEyMp2YdqYTMI+M2AqFi2hEIlL5F
	 z/WpNFCL9zlzZeTQi+cS2dqiDpn8CEfD6wFp2D0rnPmMujWb04kXHhTvh3CvjFhe76XUl
	 OefyjSjrCCuyMjShFRCRi8gH6g60lzC1PKU2ct6QlmCd4wXDYNg0qgHzjfMTRUSPLpU8b
	 vhP9gbSpqxEYIeNArKvba1TOZ5m6Z57DB1NyxLDij29zm82iqT3JcNdlNbyDXrmdChw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Cc:X-Mailer;
	bh=yvY3QvBXJsZ9hoCaufQo3QNHIHdgOY0WEhNtTriI3j0=;
	b=Izryh752XkGTEMpx4AhzFWoFrS2fLyAC9PpKvrpl8y+DC3JXO8zYEk38HYXKDqNqLs/X
	 Oyl6wG2GtIcF1gjbQcdldi9oGnWo/77kUBiAOVXDTfm14DSUGvcNXpvKSNJHOTkdgsVsR
	 8SZ+gnfZI8ogQw7OsgDj2XEO7T/TAhuJfPvZWr3iIJFNjB2MQ+xS4hcoyyjImDWJGAeSt
	 r2QciZxLSeZGkaJUIHKDzfh+E+EFoJh+RnTcVQzkVCIv7JsmmLOg7rZYO1zB5CsnoDE78
	 4mX1Q7LxBZe0tb3tSQZ9uAfIgx2LRwdrWEqspqlKHy7SxobANA7rRBKFCdsmSFDqY7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lg3HUaIm;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C54B3606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 06:36:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C54B3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lg3HUaIm
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c84abcb549so470069f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 22:36:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796798206; x=1797403006; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yvY3QvBXJsZ9hoCaufQo3QNHIHdgOY0WEhNtTriI3j0=;
        b=lg3HUaImKJPIoMbtk6a/3lWDPDIdHCbql1/7//END623VUvvdjowQbhqI2BzCYN3Iu
         1Q9tHdnA8Zuk/r8CJPV4KEATZxTqliwrmAzrq6lypHb10AnqJ59PADxKenjCEMZiBu99
         msFwcay5Da0tWE+g15JNOLjYJAXO4Uj4tc+HZikjFwxXhJ5Jyec6sSGoHlDQvq3ZNshH
         /0SgCd68XTeSvScdbXLRpflhJA2ub7XUYfqxEkI1UMDB/Rz5Uj2y8WuzsHjs+dTetLQa
         yPZs64jvWSO+j9+s6mF5EMB7g23g7Zgo/6fzg20v3ACz1nAORTPnyxx9PSg6LtjDTFQh
         PfwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798206; x=1797403006;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yvY3QvBXJsZ9hoCaufQo3QNHIHdgOY0WEhNtTriI3j0=;
        b=VXzlgqrdMQU0AxPj+tAcrqgi5BVSwxheXQIfYphQzwo4UOnFzlYVhJ8SFJFZjR2ScR
         ZyqE79izGh6RgfAuc1CUgxuQKvpn74zkLXc6D1eweAvhMmUeyp3ueib+6WL8PKOEmQ9Z
         ahff8MrxLtEDLtiHHEYJqxlvbN7rov6wYu1m9rr06PP2F6lapldfR3ZUF5u7XGAH4rUk
         VuG8Bkcw87iSwZzixBa9vc+h9hrGm3gJ+uDtfQOoMcNOoV7hHxIsYepUe1m1hGfCIW9O
         p1kVq2lo8elz2QPxq4DbmARTTyEjKAEcT0118yzQEz0/KEZZC58VlrYvPWZPlPwFV8mN
         2GHQ==
X-Forwarded-Encrypted: i=1; AL+hErFIE0BM//OFbb3OFpAxuDO4i1lj+FTe0NeVCNngoxJ5rRfmET64533a5FN3HjM6MooIeRmRyMSgHcBcHYU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8XcpTbRsLDDLJgvfavgENAbNI6cT3FLDd5EHT8PBMOfJAC3IBV
	UtNoiIcLzPuezqZwgoayPRkXM1C03c3XEekJaEQiH0EDnFjdmkgAQv/K
X-Gm-Gg: AZFdTZfPAkXR/3eezMUPQsM/Cn6NHBwnFqlx/qxB5KEz1N0yC9qwsK5hv4GSMNZVfv5
	qvAnXF0W4RUwvyIlhDbj+kt9JinGL4m0dmKK8fpPAl37g3xGRZolVzM1k2Fqhr1tVkUIGCX6kv4
	GldqiNheZ3nfXsLTjkY5uNxbLaNa19dfidPvECOQVYKNqfRTAbOrW+XtsQS/KhZwd6vJt+EGsn9
	4f1Jd+89DxtBHh/Zyc+yazVKZhVC80ilXeiYHtetnHolTGsYCt6Vfk9LP0qhkXjtBoDROwJ6R3X
	FaZCRqJAvtuh5NAMspGTzVRkgQvq0FmDbxNHyttWmT2nfV0wD99uNO1lCScTqXSIILgd/ILMOzA
	+3ffrXLt3knHKQ71a0ZO0S/ep1elylXeU+8UgzvOIs5/29qy4UKnwkQSCwheue0t+nC4G2tAtEB
	f0iKAzg87ZzsZpJlVdFLw42QJ6rV5Ks97iHyfXDHQWa8BQ9fLt0sDvzY7sBgqzMDV9CtUhHL/bd
	B0gchToLZuS4R7Orm2B+KahG88FFZ5abZBpAa23BFlN8IHo+4+k6WRPVPXIjXdDNSfHLZMDrT/C
	WTPS0lsv79108TfLgzsM+xSvXtpbV0N4Z7vwrw==
X-Received: by 2002:a05:600c:8285:b0:4a1:e672:5721 with SMTP id 5b1f17b1804b1-4bc0ed2277cmr31815015e9.13.1796798205793;
        Tue, 08 Dec 2026 22:36:45 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c81365sm4133837f8f.52.2026.12.08.22.36.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:36:45 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Subject: [PATCH RESEND v4 0/2] drm/vkms: give every composer user its own
 switch
Date: Wed, 09 Dec 2026 07:36:36 +0100
Message-Id: <20261209-composer-v4-0-ca5df3773e80@gmail.com>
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
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Liviu Dudau <liviu.dudau@arm.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>
Cc: dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

The composer has one switch, shared by the CRC reader and the writeback
jobs, so either of them turns it off for the other.

Split it: vkms_output keeps a count of holders, and a get() raises it while a
put() lowers it, so the vblank reference is taken by the first holder and
dropped by the last.  The CRC source takes and drops one per open()/release(),
which the core always pairs; each writeback job keeps its own record.

Patch 2 keeps the lock over the frame accounting and the queue, so the state
the timer read is still the state it queues.

---
Changes in v4:
- vkms_composer_get() returns the error from drm_crtc_vblank_get() instead of
  a bool, and vkms_set_crc_source() returns it, so a failed take no longer
  looks like a successful open followed by a put() with no matching get().
- vkms_crc_parse_source() failing now returns before the composer reference is
  touched, instead of falling through to vkms_composer_put().
- the kerneldoc of @composer_users no longer claims a READ_ONCE() that patch 2
  removes.

Link to v3: https://patch.msgid.link/20261119-composer-v3-0-dd470a820303@gmail.com
Link to v2: https://patch.msgid.link/20261119-composer-v2-0-a935e9bae6be@gmail.com
Link to v1: https://patch.msgid.link/20261111-composer-v1-1-9d5fa94656f8@gmail.com

---
Oarora Etimis (2):
      drm/vkms: count the composer users
      drm/vkms: queue the composer work under the output lock

 Documentation/gpu/vkms.rst            |  5 -----
 drivers/gpu/drm/vkms/vkms_composer.c  | 39 +++++++++++++++++++++++++++--------
 drivers/gpu/drm/vkms/vkms_crtc.c      |  5 ++---
 drivers/gpu/drm/vkms/vkms_drv.h       | 29 ++++++++++++++++++++++----
 drivers/gpu/drm/vkms/vkms_writeback.c |  7 ++++---
 5 files changed, 61 insertions(+), 24 deletions(-)
---
base-commit: 97429bac371273886238bfcf63d78e7405cacb46
change-id: 20261111-composer-cc9620515bcd

Best regards,
--
Oarora Etimis <oaroraetimis@gmail.com>
-- 
Oarora Etimis <oaroraetimis@gmail.com>

