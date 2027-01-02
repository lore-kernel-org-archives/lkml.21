Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798877397;
	b=2sg8Q7RtmH+X1vUKrqBzwRyhy5B7lfGz6wLKPsI6/0DLHj9qg6ESON8BMtEDj3vxxa2X
	 b/oNKlxW1NDOkhSRcCRKDLIG72EmW9DleTHx9YlBYkDPxJu8vfYabjmu4kTLaUhJqVbXR
	 Ozx2euGHldMmxh7jgpL3UKlWiXC9iOoCyzI3rCSBpi3tWOMueL/dJzPTfbaXnuU2dC94f
	 5L/xW3VXZqax4usQxUFdikjkMaJ0UCTb3VGC9ArD5U2roXGZRXuACeAKETkBTnhwSAx3P
	 qmt21IYBAFVE3iYxXOXTQkS0x5qNEGLaXUXP9yNWjealwdRkdyRkaBiC9LtafXPsnqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798877397;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=HH+NnTJER9glMcp+hRrWzyOVy8kTBaj6aBbAOWCOVZQ=;
	b=QB4SeUH1HkN6MxcyKD/9C4qYP2CPjOdT2YX4l7jI/oa+3YNJ1m9nIIsCwIeko0gilfv7
	 4LWDjcURnx1DAGHN08WXAEIK6JrWDNZ87VlaQGzN6Cd57+UTGKtkDqxOzh5soo83QHBQC
	 cs+qa+b3H75gqWU+rq3Kkta5tRcEVN6KHv1qkgFWPdIzKLd95lf/ht2oBfMLym//YkL4q
	 v6kJ+wXa9biZ/zEyxGVIzIMSQLTOGZAMVEiToc9GV+jgFHQihh2K8+QovVEbEkHUAXxsW
	 01w13DFis9WacIgdoHEGClpoISxp4w+L/l+06QNt12gmZQMt4qAoTFi5Wll2cWZ0vdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oBjj3Hvu;
	arc=none smtp.remote-ip=91.218.175.81
Received: from out-81.mta0.migadu.com (out-81.mta0.migadu.com [91.218.175.81])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC1B606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 08:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EC1B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oBjj3Hvu
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7D77uZ6FS+fQdz+ATqHxl2yN053vEvyfJbnamVwbChE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798877394; v=1; x=1799482194;
 b=oBjj3HvuGs+jZWlFUSqdOUl22KmtWtuLo4JxEsBO68dP+vYSaehMKGBefsbjrpWN4v0K3qvL
 mXGLLLAQoXwpPanbo8eOYO60JURCj76UJNUPpv26iCJcH1TkX7I6WV9r3VOYuwQMjWXiG3EWq6B
 GyQXqRw7x6J8gDFhdq7HTBiY=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 23eb344d54cde15b;
	Sat, 02 Jan 2027 08:09:54 +0000
X-Mizu-Trace-ID: 23eb344d54cde15b
X-Migadu-Flow: FLOW_OUT
From: Sreeraj S Kurup <sreeraj.kurup@linux.dev>
To: axboe@kernel.dk,
	hare@suse.de,
	hch@lst.de,
	kbusch@kernel.org,
	sagi@grimberg.me
Cc: sreeraj.kurup@linux.dev,
	linux-kernel@vger.kernel.org,
	linux-nvme@lists.infradead.org
Subject: [PATCH v2] nvme-auth: reject invalid suffixes in algorithm names
Date: Sat,  2 Jan 2027 08:08:52 +0000
Message-ID: <20270102080852.3162-1-sreeraj.kurup@linux.dev>
X-Mailer: git-send-email 2.55.0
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

The DH group and HMAC name lookup functions use strncmp() to
check the supplied algorithm names.

These comparisons only check the length of the known algorithm
name. Because of this, a name with extra characters at the end
can still match a valid algorithm.

For example, "ffdhe2048-extra" is accepted as "ffdhe2048",
and "hmac(sha256)extra" is accepted as "hmac(sha256)".

Use sysfs_streq() instead to compare the complete names.

sysfs_streq() checks for an exact string match while allowing
a trailing newline. This is useful for configfs attributes,
where userspace writes commonly include a newline at the end.

This rejects names with unexpected suffixes without rejecting
normal configfs input.

Apply the same change to both the DH group and HMAC name
lookup functions.

Fixes: f50fff73d620 ("nvme: implement In-Band authentication")
Signed-off-by: Sreeraj S Kurup <sreeraj.kurup@linux.dev>
---
v2:
 - Remove the unnecessary linux/sysfs.h include.

 drivers/nvme/common/auth.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/nvme/common/auth.c b/drivers/nvme/common/auth.c
index 1fdc4e4ed0b9..50ef482ef5a1 100644
--- a/drivers/nvme/common/auth.c
+++ b/drivers/nvme/common/auth.c
@@ -78,8 +78,7 @@ u8 nvme_auth_dhgroup_id(const char *dhgroup_name)
 	for (i = 0; i < ARRAY_SIZE(dhgroup_map); i++) {
 		if (!strlen(dhgroup_map[i].name))
 			continue;
-		if (!strncmp(dhgroup_map[i].name, dhgroup_name,
-			     strlen(dhgroup_map[i].name)))
+		if (sysfs_streq(dhgroup_map[i].name, dhgroup_name))
 			return i;
 	}
 	return NVME_AUTH_DHGROUP_INVALID;
@@ -122,8 +121,7 @@ u8 nvme_auth_hmac_id(const char *hmac_name)
 	for (i = 0; i < ARRAY_SIZE(hash_map); i++) {
 		if (!strlen(hash_map[i].hmac))
 			continue;
-		if (!strncmp(hash_map[i].hmac, hmac_name,
-			     strlen(hash_map[i].hmac)))
+		if (sysfs_streq(hash_map[i].hmac, hmac_name))
 			return i;
 	}
 	return NVME_AUTH_HASH_INVALID;
-- 
2.55.0

