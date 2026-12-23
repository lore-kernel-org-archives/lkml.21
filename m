Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798040940;
	b=CJR9OZfTlHCgAHT944XBkFwz8bFaxystYLsO20BHTQVhNcrF636+YdZHtT5II1RqzDwZ
	 y7MZ8Ry48SmGvPXwEFPpaTRYhjRjkHVQSkPKvbmkgZp4BR1lis2tvgOedvYbgYHtiDef7
	 Ml9V81ooxgrVWM8jNtvSaCKmhAMR4UgbimA2u1HElzi+D9JKXCrMsX7wSs9epwhtN5pfK
	 Z51JFK1XtB3i3k/qWifXq6Clxiil7e7oBeLUaWP+n2aZhYk8954Nxe+EQTh/3OfdCu3Py
	 ZvMcfYkiMFx6Wo8fsDv9ynfBxzh4/H4nxS5ys8pPlFuMPvb+quLxilWtMK++tFzq/ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798040940;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=regBQhwUqfrVaUSuBAKCc5kKWjmN0igLtPiObzBRTF4=;
	b=hylQeEVYCvn9BDdN/owJB8/DU/jMJWJB7oTYu/hh/oq4A/u5WD6Ni0ItHDqzD/o+xAqr
	 Gstzq3wgGDfhWkmfcemK5doilDZqavBcgRR0PGZLbgLQjHVNTpFeEYCDmGI+ILsWb9FT6
	 sj2d7fSUYl6NCaEVIDNw4dI+eWsk0t7RidC0iBS3pmzs3XukOfiXJhS3zEEpMoD4t+afz
	 LiBZaLkIw1yxYnV38Suxso6XI6IxHhhoY46CW7NLrtHdKfSefJOU7LKqK4J5J4qYtckVI
	 WLsX5Jppm2+7iPkMYSsJLOOB/Fmec5A7GW+PQaI/F1A33KkRGF3eQa0UVznXcEwqrZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VnTmxnWr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B70A606A31A;
	Wed, 23 Dec 2026 15:49:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VnTmxnWr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8035C1F000D9;
	Wed, 23 Dec 2026 15:48:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798040940;
	bh=regBQhwUqfrVaUSuBAKCc5kKWjmN0igLtPiObzBRTF4=;
	h=From:To:Cc:Subject:Date;
	b=VnTmxnWrFX9LUkk9bIOY9mRSDXYATfb9q/NK34D+Xss5OENZuYH+eABdjD8TufWkb
	 gS/EiIx3lEfp4l3OOetHhLrndyRCyDeauQRzQ1HI1/O2W1HY26RVPpN+5rlzuppBP9
	 NsEuTvaRtkRqJ2vbKpg+ECBJua3HEmrbKXye1RyeK6Oyy2X1S4jvovyAaS3z1Te66m
	 W+YsVq9GMG7nhAqAbPb/i/UBQPGnjZdwhiJt1LVcZKOzesE1XTTpqIw7PJ9bHnXDRl
	 Xakk2Y9C/DSrEgQhUetd8tHoKGpeic66BjZ6B/SPG/AMs6lOR/YW7SGXNw6dAe7GU/
	 xkQdin+PC6hUQ==
From: Pasha Tatashin <tatashin@kernel.org>
To: corbet@lwn.net,
	linux-kernel@vger.kernel.org,
	liveupdate@lists.linux.dev,
	pratyush@kernel.org,
	rppt@kernel.org,
	tatashin@kernel.org
Cc: linux-doc@vger.kernel.org,
	rdunlap@infradead.org,
	skhan@linuxfoundation.org
Subject: [PATCH] docs: ioctl: update the liveupdate ioctl range and contact
Date: Wed, 23 Dec 2026 10:48:57 -0500
Message-ID: <20261223154857.2321076-1-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

The ioctl registry lists only 0x00-0x0f for liveupdate, but session
file descriptors use the same type (0xba) with commands starting at
0x40. Extend the existing range through 0x4f to cover both interfaces.

List the Live Update Group and its mailing list as the contact instead
of an individual maintainer.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 Documentation/userspace-api/ioctl/ioctl-number.rst | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/userspace-api/ioctl/ioctl-number.rst b/Documentation/userspace-api/ioctl/ioctl-number.rst
index dbe462040999..cd931b113cd9 100644
--- a/Documentation/userspace-api/ioctl/ioctl-number.rst
+++ b/Documentation/userspace-api/ioctl/ioctl-number.rst
@@ -385,8 +385,8 @@ Code  Seq#    Include File                                             Comments
 0xB8  01-02  uapi/misc/mrvl_cn10k_dpi.h                                Marvell CN10K DPI driver
 0xB8  all    uapi/linux/mshv.h                                         Microsoft Hyper-V /dev/mshv driver
                                                                        <mailto:linux-hyperv@vger.kernel.org>
-0xBA  00-0F  uapi/linux/liveupdate.h                                   Pasha Tatashin
-                                                                       <mailto:pasha.tatashin@soleen.com>
+0xBA  00-4F  uapi/linux/liveupdate.h                                   Live Update Group
+                                                                       <mailto:liveupdate@lists.linux.dev>
 0xC0  00-0F  linux/usb/iowarrior.h
 0xCA  00-0F  uapi/misc/cxl.h                                           Dead since 6.15
 0xCA  10-2F  uapi/misc/ocxl.h
-- 
2.98.0.rc2.307.g244b56dba8-goog

