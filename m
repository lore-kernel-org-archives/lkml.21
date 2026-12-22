Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961915;
	b=DO90/WJj+xgvU66pkedhsyiTg0ykXPEyWsMy2D82DqYuwn+czcOxrBIsHf6dJeOdWwff
	 lcuTzJ4GM+rLuftwXrUfkep4FMbIlZ5SCFusWn697mPQfVRpKTnxdYq25ZMhBGKrOc+S6
	 pbDQMEvFSv+SbYqe5pHCRqpk/UWV28E8WIG7WshrJqtPqbbRmsO3ra72hEfx4s+Pmg4tR
	 o8B+nNsMmftoDt0WNkuCr87xodVA3CM+mqsEDUL67qw/lLY0IJjMrcsnC4KaegAlIzOdD
	 uN3PRa3abL08WRpxNew85inh4RWsUp6s8MArbi4xbBGsx9E3cajkrlqbyUEHCO86tIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T5elsGqxQrnNXbT6NU2ftrggyF+elXezWXBqgPBSMZY=;
	b=kZp47/Fcc18K+fZRzFtIEXEq9CoJ620UEbgfSIFOp+OK8g9Fu0LWn9KqGDN9EQil7/Gf
	 ZshJyP3Jh0OiKdMphRbBk4DeCqWKcPdNyj8rKfaPXQoW9dcw7ak18r/kPReXeAEGkuUPP
	 VSS/bPZey8PV2qDwgEwxHz8W/ZWFywbXRoNXWKEDLYaeQWrG8uSVl6l6ajvCQaW18z+CC
	 SGgiYpYgmh9q+Z/6Li0IkdgOyGhg7I/THy+A9hR4UvIsPj4ZLcFdr1DIAtgteRfqDmhL7
	 H7wweFZAIxvyQtihpyc5bzJtQg1XkYTKdGB/1WRyviux+Aj55WYGVPxwsWWQKC4RLgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GZLoul1i;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC54606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEC54606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GZLoul1i
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-13985f8229aso825086c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:51:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797961914; x=1798566714; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T5elsGqxQrnNXbT6NU2ftrggyF+elXezWXBqgPBSMZY=;
        b=GZLoul1ikX//dT1xLnIMrQkZsmQXW4b/cElzNCkcLp11UAAKqwtNIJQUAm+sa+SIvq
         Kq6IuG4NZYGW+MSJjxUZytOgSIq79W9x3C3ZemINnK6FKL4MECaxne3HBt0kkAL7vJQ/
         OpFKJW1RmFkoPVUAUZlwICYOAj8fhZwYHISSAzZYvxjTD5TVexm+moZoMx7fFLZp/Cpb
         Utoo7iKhyclyPtrpX56ItzvcznsxM7Agtb0/GHK5R1z1bg5/mPFnjjrneiUgKHUc3FHf
         TWYuGWQMuzrnzlquyS87XZsUs0IDH3VBee88V+MIWuCnOZYnC7ceij4RnDN4uVXBINq2
         dw3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797961914; x=1798566714;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T5elsGqxQrnNXbT6NU2ftrggyF+elXezWXBqgPBSMZY=;
        b=I3s1jyb42pewIEpuqKLg0CqWNS/LAkYR/sTKxNQtoZd95EM0fmqczKhqs1+VjIgmbt
         dtYaFyDz1roWz1EVjD1n4ansuy5H8gDYNeHAJVzaFO1bc9tVxalpE8DnoAEIYjfbpSHL
         Z7fmKPnOaVk+TdH1DAlHkBPAyFmJ9pcBcRZf/Zz60HFjJ5pw3X6iPhkNq6Hc54FEbW1A
         L/UBHqTKrD082/Jxe4eUVIq9RH2Va9oddtrv9bnoaA7VFvBUtqVuPTQi4NwHZ4sZYPYN
         P6HoQdEniz7oSTwQb+1kEXzEVRwa2YW54Rk+boBQ+tB7phUjlb0HnBQ8POBwEOPsNK7V
         /dBQ==
X-Forwarded-Encrypted: i=1; AL+hErGe/3mgjA0zQ04mI83lecYKYQq5DOZ/Ts6vJHEydb5Dy+eEAw5MH+D0cysyd/Rok5cvigp8/SqzjUvtXsE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1hPqFkTlBgQ2bkrgqA/ETYeGY9gXh3CAFoIBEGUmXvwuOtfNZ
	R3zFDLLz0G5pXNCXvdDDKyCBgnizeEPVv840SGq0U08RmWSATPECLy8=
X-Gm-Gg: AZFdTZcs5AxgQwnlOGf6gYeurJzirPm1rtT9PsCUovQJvbfP5yfhinmIPd/Bt+DQeLN
	bhmI1kdSqjP9FHSWSuCirfiwsVG+PczO1goYh9o0JIKr2AjqJBnAqXganw8Lc435ItYKqmohPUd
	Ud93Oho4fiVyuBpCROkeqNLpdw1qGGhzEYDX7ZBh11ANBs2B4FvPe31btPXbJEfy+/Cv9PJDVvR
	bOo1CEbqDH0OguVJJI5nU4cEYizoijaCdRWA2ZSRybis7uuLHBkzsdI37lSdtqOvpB2jZ0KvHVI
	UbRkYIdSZPyUMJJBlNoY4sZ/j38c+dxFKXJQGcqukmumbL7lHEfkBtTilWHuvfD7r1H4oMueAXT
	ivbgHZq2XNqE3RRhO2ecYPpIhGcZCUXbiHgfPneiATsVH1EQf+4KbCGPk27TGwBYe5/yJajLS7I
	dFp9g/jQxsOKanignWZplsp9SUwBSQvn/C1ZcMdjud7ZskLsROHysS1SRhpEZjczI66iXdDqKh2
	ObM5oB/7pElk1UZ39MUU88gnCYmDb5J9q1GtWDi2ie8woJuBStBxQkLJ5WwSPwONB2tPJ6XyLyn
	2d4Cm4sII6PeO1xEe7BCTfUDDMLl6YwABlfp6RAhsQ==
X-Received: by 2002:a05:7300:2d06:b0:35d:4185:5395 with SMTP id 5a478bee46e88-38b182a1962mr4018131eec.16.1797961914184;
        Tue, 22 Dec 2026 09:51:54 -0800 (PST)
Received: from localhost ([2a09:bac1:36a0:40::2a5:84])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm9441980eec.15.2026.12.22.09.51.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:51:53 -0800 (PST)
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
Subject: [PATCH 1/4] drm/amd/display: Fix EDID leak in dm_helpers_read_local_edid()
Date: Tue, 22 Dec 2026 23:19:24 +0530
Message-ID: <20261222175049.1212607-2-muralikrishna2444b@gmail.com>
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

dm_helpers_read_local_edid() returns EDID_BAD_INPUT when the EDID does
not fit in the sink's 2048 byte raw_edid buffer, or when the connector
has no EDID property blob. Neither case frees the drm_edid that was just
read, so it is leaked on every detection of such a sink.

Free it before returning.

Reproduced in KUnit with a 17 block EDID: kmemleak reports the leak
without this patch, and no longer does with it. Not tested on AMD
hardware.

Fixes: 648d3f4d2097 ("drm/amd/display: Add sanity checks for drm_edid_raw()")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-5db7be8c-2e59-46d2-b3bf-37e1b52f73e4
Cc: stable@vger.kernel.org
Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
index 2bab812dd0bc9..bf73d6ba51f54 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
@@ -1382,8 +1382,10 @@ enum dc_edid_status dm_helpers_read_local_edid(
 		 * count can hide (e.g. HDMI 8K sinks).
 		 */
 		if (!edid || !connector->edid_blob_ptr ||
-		    connector->edid_blob_ptr->length > sizeof(sink->dc_edid.raw_edid))
+		    connector->edid_blob_ptr->length > sizeof(sink->dc_edid.raw_edid)) {
+			drm_edid_free(drm_edid);
 			return EDID_BAD_INPUT;
+		}
 
 		/*
 		 * FIXME: amdgpu_dm today does not consider the HF-EEODB, which
-- 
2.43.0

