Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961924;
	b=u5vhR/1KJ6Rf9u9CO9CpjOtPVcbEWslEQfv+m9FUDpGLHw5XakBe0QdPLCGjlHBj8eEX
	 KraNmv+g2IH93cNptTedQwLBrFqf3zP3chmCnjjnmtbpf+JAqjURVXogAvjiDYbZusHVt
	 U2VHNNyv0iGdofek9LopxTVLkhabI1PE9SvkZHPsQTgKFjEyVFdHg5tsrbP5QuEb4c8sl
	 0op86XZ2iZBsdUtch18y5P2hkSsYSMJgQufB8LGvbv6vlId/0hy7yqs0vdLZczv03Nscc
	 HJtFOrIADyRa4sD8KPMJ4gzXz99MMeJ7QagR+eWLh4Mk69PWmWfs+9XNlj8aFehPWOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d74AnfPQXbDLTogpRgM6Dqe7HbShCTo4emQPrbVzh1g=;
	b=YAlwHUj0KQIAf8O083wN1cyNSH6U0moNr8xpj6zlUAz5hamfJEWVj3k+fuEDyPN2RZ3R
	 3PMmOWsOx5XHX0qs2P6OniLpGtNhkzMLoyQCCyybOCOhv9cDPgmLza+DaTlNLYfNfH/AR
	 EUqTkfiFtjRpcG8mL+xasmCU6rY3IxFML49Mmsw35ij/4nX5lfMxfFIWrEJZ5cA8hdHLs
	 M0jxhUKs+hyY9Ump3DfObuhLB330G1zsO3I1h5ND3Beu1brtHov2gYmaXDKrgiTh6rnYe
	 QuyT0ri40OUsQTKae5AzqhNFkogziZ2+ow11czNVfKoMkGdq9JNXgG3h6eLp+zSD8ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFyWxd6m;
	arc=none smtp.remote-ip=74.125.229.2
Received: from mail-dy2-f2.google.com (mail-dy2-f2.google.com [74.125.229.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5773C606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:52:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5773C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFyWxd6m
Received: by mail-dy2-f2.google.com with SMTP id 5a478bee46e88-327b1d5824fso571925eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797961923; x=1798566723; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d74AnfPQXbDLTogpRgM6Dqe7HbShCTo4emQPrbVzh1g=;
        b=KFyWxd6mdIADmZ6qnzATDYI/y+gwoRP83oQl5QF5b4Utd/BIeMxJN3L/e6UyYmULU9
         7KulMLmtCm4Jphd+yyGgvG8P9uALFaixUSi2fV6e3m4pvIxOwsZX0/Cn7N+rG4c27oqa
         A9aoAmqEpw/cshYWlMtwC5w05R+zDauVAxoLbidlNWsEgf+kMykZeFlwx5TKD0TxER7a
         p0lDKa4lG1wQWFL5Jr2OaSBy9O2w2s5wGhQeHzY5gw8RjCLFZezA2p4w4NW9AQZqg6V0
         KSMhD0WA/qDDd/xnlEDMEASyda64fuAb8VpoOU6ecUrKZhobOVhfkh4tbWjxWZ8S7XUt
         WkRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797961923; x=1798566723;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d74AnfPQXbDLTogpRgM6Dqe7HbShCTo4emQPrbVzh1g=;
        b=ebBMtSa4rJwP3Guzwu7wzxLGVBffhiF26rynOb2mB630qTTFvqWDBy7uSr8ShE7qaG
         GB3rslXM7Sd3C1sxnm38sg1zh12S5vC8p8Ncu2kTTBx+y+PBkjpiwBSZWMco9RblJDeF
         WBXCsZeQqEI0Z59mOBDL+4YRbpbky70B7ZUJ0ErZ1XmKz7vh/CWkhAlVqTA0yhdSBk9U
         hKX+ag4ZUarwhGMAG1APNzfdGYDhe/Ug7gyjqEOWsNaX//GP2plERUjvnHf0SJhO29ND
         oRNRyA/H92GBCu2nmOeRoRhnrk+7mVy8L8yhoaD80+wXMxPwnQYnF1+jBMxEfuR8dfTC
         BagA==
X-Forwarded-Encrypted: i=1; AL+hErGMSMPccRiOZ3tzeDKXd5BGZW6SbSEEkuqQ8kGfaYSVCJfl9QHElqCdJW3PvGvElfvrhZnIkLevgiKAtcM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqMFkmvwuiojusQKAAo3LMb2TRGI3+yGTiWvOHZ7b4jb92P5U2
	Ixh6ITK4qeb4wPBqtOvpsgCBA+RpCKuVV2tRODnj7SG3ychWo8MFqEKcroEwRrA=
X-Gm-Gg: AZFdTZdvfREvproEKEiYWb5vs8R3UCM3Jji0fMEcfgNsibZ9qXMeQ3ITD9voXOWH8Ga
	IegFUvr01BY/x6oSbEx+UEAWocPpSwTmhQxGfF4bdNScQNHdOvuUIrOWwag7tuK6VKUGY6DKGb/
	HLoMfUiEoABZSi1GDzJ1+QGLW7d6kyBnzw8h1614uogYxkmfYPyYkD7EosrBFHSwRHxjozLXVKv
	Pgg1aLGJSiHsmIjBHloc/muAF0NTPzaiZthdpd9LdRPu3zH8WmjjdIFhEy85LLb2zWfhh/vJvh3
	1CkVTpUKSVkeJGcd+niWMcOzILzg+2E/s+mc12F0oM/Sq0suYHmof3de7ocYTVS+LkQrYeHtcEM
	5YHrQ6TXOVKiXeWs3oPEVRvXC8rTlOnxvAz8gUIvTE+I0lI/GY37Zk84j6qRZdxGsG8HYF2s6I4
	QG3jAhARj5QgiosgvfXSdBz+DUW5FdJ/oKWRvn5UkyKTir+waCM5B80LI9NnZPpWWvhwc1r3YqO
	hLrc83Zu7NPoqdvwcIo+SW75bXGLi03GmveidISCxuj3Fp7PPiO6qNwI6Um6aX0ps6HhyIUc/TP
	AFpkNL5aNDMFMwXSDNlnzgDAGznssfOUMmQwGi1FF2UiYJbzGY0L5SqVLKAAJsc=
X-Received: by 2002:a05:7300:2207:b0:38a:b255:3ca6 with SMTP id 5a478bee46e88-38b18205e59mr3773176eec.10.1797961923410;
        Tue, 22 Dec 2026 09:52:03 -0800 (PST)
Received: from localhost ([2a09:bac1:36a0:40::2a5:84])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm9441980eec.15.2026.12.22.09.51.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:52:03 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Harry Wentland <harry.wentland@amd.com>,
	Leo Li <sunpeng.li@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Rodrigo Siqueira <siqueira@igalia.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Alex Hung <alex.hung@amd.com>,
	Takashi Iwai <tiwai@suse.de>,
	Fangzhi Zuo <Jerry.Zuo@amd.com>,
	Simon Ser <contact@emersion.fr>,
	Daniel Stone <daniels@collabora.com>,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 2/4] drm/amd/display: Clean up the plane when color pipeline init fails
Date: Tue, 22 Dec 2026 23:19:25 +0530
Message-ID: <20261222175049.1212607-3-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222175049.1212607-1-muralikrishna2444b@gmail.com>
References: <20261222175049.1212607-1-muralikrishna2444b@gmail.com>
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

When dm_plane_init_colorops() fails, amdgpu_dm_plane_init() returns
without undoing drm_universal_plane_init(). initialize_plane() then frees
the plane while it is still on the device's plane list. The failed probe
later walks that list: drm_atomic_helper_shutdown() locks the freed
plane, and drm_mode_config_cleanup() calls its destroy hook. The latter
is what KUnit hits:

  BUG: KASAN: slab-use-after-free in drm_mode_config_cleanup+0x9db/0xb40

Call drm_plane_cleanup() on that path.

This needs an allocation failure while the driver loads. It was
reproduced in KUnit with failslab and KASAN. Not tested on AMD hardware.

Fixes: 71bcae3e7a8c ("drm/amd/display: Add bypass COLOR PIPELINE")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-c73cfe01-2981-40a4-9f20-42eb58a1bc98
Cc: stable@vger.kernel.org
Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c
index db07b6d9110c7..4486d4234ce91 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c
@@ -2324,8 +2324,10 @@ int amdgpu_dm_plane_init(struct amdgpu_display_manager *dm,
 	dm_atomic_plane_attach_color_mgmt_properties(dm, plane);
 #else
 	res = dm_plane_init_colorops(plane);
-	if (res)
+	if (res) {
+		drm_plane_cleanup(plane);
 		return res;
+	}
 #endif
 
 	/* Create (reset) the plane state */
-- 
2.43.0

