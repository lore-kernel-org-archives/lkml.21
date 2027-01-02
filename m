Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798876099;
	b=POBYa6VlM+ZYukC/K2EYcgsusBNnVd4LvinTnAEH517PjW/NLJRGn1I3QG+xjQHH27hZ
	 B1r9eNhDsNpD7KRtSek3j5BpnNmi/eo2A4bw+MUal8it04+pwM8HpKBPMBR2x/xwEusmT
	 EJKpcsSkwcop8AHELZS1ShD2RMQUxz3D3/jQdiiIU4Ks4F1tUYnntwSTDwnF/so689+Dg
	 TcgEsrpgWpYWbBioAitxLvevuh54t8MrsJreDjMUssaS7Dxb8COrVyDfdHQHFyg5Y5FAY
	 Wi1XQfFPvQjC8g1ZaRAeAuBtceoKfcjp5FGZAo4+KMafCpD0K4mkehpaSBV5L88KvZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798876099;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=u/L/eK+HocuBMB8+b+P+oz0xamF1aBbuv0R20VSUGIM=;
	b=RsQVNO6LfI+Mz97uNPbvM7PvIlYz8bEftoikVSWUOw49XKxAXdH1CLlk/LHiLS6cQUK3
	 cTOsADaG7P8ha8p4Syzp2ozG2LlN/kgQ60dbTZ2U9SQvWt6c6zcKpD/wZO0Qzh+TrxDc0
	 DjsDlJJFUKlL+hCPPsrGLM4mWslrV16HQSwHlZObWLqF0w/NgW8w98Y4385Az+rwJyBis
	 J+C7Qai9uQMKjDHpL5e3T6Ku4XW52t+NVYEHjfnEayx4cYkwACE/6goCGUgOsCLpE8MNs
	 rXSFjXL071Zqc3lB40pARv3liGTa/xlN2hTzIMxJGwe8UIzOoZpduK9Af+MHaOQCZtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FMWRNKjs;
	arc=none smtp.remote-ip=91.218.175.207
Received: from out-207.mta0.migadu.com (out-207.mta0.migadu.com [91.218.175.207])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B68B5606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 07:48:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B68B5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FMWRNKjs
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=57l854YDKJfeOkm+2ue+cXPzKanVEOz2hCuCvjw7AYw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798876095; v=1; x=1799480895;
 b=FMWRNKjsO5f8Qhe2rrkFAzYayLJnShGFRQWaXTC/VsaAEPjlg6hGaHB75RLuwrhN8IU9Rh2G
 gwCm8V2iuO09RppNYkxERSOoW9T0SQNOc+Efl23U/5EUHyiWtchuaZfrbBm0OCwTQL/M3rkY0p0
 yq+HwNi5KeKzNdVw7f6uFSzQ=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2f7b9e6ee2593c86;
	Sat, 02 Jan 2027 07:48:15 +0000
X-Mizu-Trace-ID: 2f7b9e6ee2593c86
X-Migadu-Flow: FLOW_OUT
From: Sreeraj S Kurup <sreeraj.kurup@linux.dev>
To: kbusch@kernel.org,
	axboe@kernel.dk,
	hch@lst.de,
	sagi@grimberg.me,
	hare@suse.de
Cc: linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	sreeraj.kurup@linux.dev
Subject: [PATCH] nvme-auth: reject invalid suffixes in algorithm names
Date: Sat,  2 Jan 2027 07:46:30 +0000
Message-ID: <20270102074630.2769-1-sreeraj.kurup@linux.dev>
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
 drivers/nvme/common/auth.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/nvme/common/auth.c b/drivers/nvme/common/auth.c
index 1fdc4e4ed0b9..2aee42f13875 100644
--- a/drivers/nvme/common/auth.c
+++ b/drivers/nvme/common/auth.c
@@ -13,6 +13,7 @@
 #include <crypto/sha2.h>
 #include <linux/nvme.h>
 #include <linux/nvme-auth.h>
+#include <linux/sysfs.h>
 
 static u32 nvme_dhchap_seqnum;
 static DEFINE_MUTEX(nvme_dhchap_mutex);
@@ -78,8 +79,7 @@ u8 nvme_auth_dhgroup_id(const char *dhgroup_name)
 	for (i = 0; i < ARRAY_SIZE(dhgroup_map); i++) {
 		if (!strlen(dhgroup_map[i].name))
 			continue;
-		if (!strncmp(dhgroup_map[i].name, dhgroup_name,
-			     strlen(dhgroup_map[i].name)))
+		if (sysfs_streq(dhgroup_map[i].name, dhgroup_name))
 			return i;
 	}
 	return NVME_AUTH_DHGROUP_INVALID;
@@ -122,8 +122,7 @@ u8 nvme_auth_hmac_id(const char *hmac_name)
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

