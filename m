Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692813;
	b=w94OtKnVMAJ5nlujLlvAsGbQt4sG59KL5UfATH5u8OX8npZ96tytp99Qnsdj3O+6z9Nx
	 6/0XYh6dNyD5jVzawoerqBdmpHKlYx6qfDz3ZmXCcKtMyAlv8OUwHOJif6GBmNkP9tB6q
	 StSblZPRbN88/RNoNjpgQ5wD83GZv5lvJ79OPZuzaRRBtn9kWwQE2RxoWoP7kpF57Yxaq
	 pJK9s/PfBFO7y61PLjvGkk1a8to5auQGNSJRt9u8+7GysAyF6Y4bTFCyiPVMbsJbQHXnP
	 CKQyfZ5IxzZ/YVSZ0w6AlPwnZoTdeRrBBp3X1949A1zxfhv4K3W2IKg6/yWo2agzTdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2MJzIlqDWpmfpD2diRpTCi/ak5as/69t+AhEYii4T/s=;
	b=3rR4A6ELm8n1qzwdb1BAoe4BIaX/abNP7DPHr2jS3Cs3Vny3/QkuXztJsIs3vpenE4/D
	 NslvV2aMUjaVki2y0dt5ubuXNPV7TLpQayQmHbn/v+lYARZGefE/e3hwuF4u5SVvMyjVg
	 ZsuhJc0wVY1irVRTEcVy3bkYhKHwQW2KaXi5FT6dUlHMqIKhfjOBef6sIiKcaFQ4Fa4G2
	 2g2F4WjE7qajaMkGA3JBE0oPOxVmbV/5VFKt0juf/bFb5fT64K2ld6a4taPxweZi6SI3G
	 8qF5X7zkEIy9RMQAgyxo3h2XQUVkdj0vKWz+jktYTfaI6gnoGJmoeoJe87jcn40Jpjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=N9k55u4x;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C7B1606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 01:20:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C7B1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=N9k55u4x
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d60183f9so313332c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 17:20:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796692812; x=1797297612; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2MJzIlqDWpmfpD2diRpTCi/ak5as/69t+AhEYii4T/s=;
        b=N9k55u4xY5QLYADv5edz26O9DS15IbeYfpDienEgK5TbKYQTAvbWaedKuNPsE21X/Z
         imksfAQAe1nRd3dAY+JCccCfjrRb8Zoxu4XoQ4P0WhND5GTmKOYirn/2rA7RTKAw43Kl
         sNl5NFSCgq1Nkfu1PFzJ5Zvm0gS2HusYK2bVQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796692812; x=1797297612;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2MJzIlqDWpmfpD2diRpTCi/ak5as/69t+AhEYii4T/s=;
        b=NISHcLc+KSCCtYb5lBjjDZS0Sg/smYzA/5gMYsU32PSSTmXV4z+iwoDRoxOfjktZdk
         6VBQfbAPzBgDW3OlDr1SXDD4HpAHcnCn3fjQZ0yG/zPobMYTOvGFz0msBLV4Dlm/N2aw
         5ug/25IEEgN7QTb3mSf0+LWOMC2puvf/BTb27GiGh3WqcwsOPa1h9KIM8qGvKo0iyVyL
         sfJDeNxo9/S832lNl29edwqWKMnDwRVXE62OEXLqiymh+QbhfC2gLm3bhaXqxBVLlPSx
         7eDChD0F8XwOrmF3WYhmlbeEkke7/EgCtABGk4rvjOICUmdWCnSSrV/EJ6gcBbza4/qy
         pdtw==
X-Gm-Message-State: APuU4Z9/aFq2zP8rpGnp6Pm/626zzHFJws7+b9sFSF3hzF1/GNnMlaQl
	WQV6azhORsVcs02O2ScwB/WL11Cddyd2xWigfA1a1bfB81lA2c0tpkfPeOwdcW4+KWN9q5tJpOK
	N+L0TMMTpCQ==
X-Gm-Gg: AZFdTZcCChZVS8hrKVmkX/bXfiekF4OCfzKjJ7RjedvAi9PYR5lu4o5FuInfA0wKBOe
	ASErlMi4brYsgyLLv0NzXiqvW2wYq7pUfGXIe4iCAPi74BYTOhFhd9JUmn6X9zTL0jK7rtN/hJU
	RQ4SjDP3Jwkj+FbNKT/zpzykvxLQoUX6HGC+oQjoPRhsZc7Go9gBU5vom5QOyWvkE7q5XV3DwSc
	YpVVgOMltJiSe/XGBa2uVoFjlHxPVyXJ2XvXhcbADIHYYi9lXqsTeOtMEC92d5gtSB6TNyFLk/t
	1niqFyyanxxH1v74XbItN/Oa30/vexNg8gAjkAIKoh8Z+ptHUjHY/0R0wlQKb1G/q9A3FTmv4Z0
	iGE532On7FfVN62phVm5zgxYq6cGmWDUvMrmFE/xQxpu7qF+V0biM5fqCRq+7pkpmvny7GF3qNg
	jiPwhMqlouTPZRI4jtslqvz8bULxzMd7SIqUAVzFrc49NQ8FPOrRsF8BjiaTenPKq2n/D100M31
	CAPcfAY7orXQny96gtsDLuch7sTzBBOYOOhouJ8GSdVyCZsFHzNE91OgnFdd22msfSubm8K6+TW
	YWaV/lCJCqx0p38lTx1OASRiCx1nwQZXdps8/1ePFHAE8onT5QY/C5vBE4HEuK3sJUc9TAHwtkG
	hhYIeSC5iB4TD+n5Fp9zzi/TQBZOROCYH9EjdsejdpigYm09DSGo5/MQZbO1t70DS
X-Received: by 2002:a05:7022:b150:20b0:143:3c9f:10a6 with SMTP id a92af1059eb24-1b5d705e4aamr10613222c88.4.1796692811685;
        Mon, 07 Dec 2026 17:20:11 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6451976sm36467456c88.10.2026.12.07.17.20.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:20:11 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	ntfs3@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] fs/ntfs3: walk the attribute list under ni_lock in ni_query_ads()
Date: Tue,  8 Dec 2026 06:50:07 +0530
Message-Id: <20261208012007.3085505-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

Reading "file:query_streams" lists the named $DATA attributes through
ni_query_ads(), which walks the base inode's attribute list with
ni_enum_attr_ex() and keeps the list entry pointer across
ntfs_utf16_to_nls() and copy_to_iter(), but takes no lock.  Adding an
attribute to the file, e.g. creating a stream, can reallocate the list
in al_add_le(), and the walk goes on in freed memory.  One thread reading
file:query_streams in a loop while another created streams of the file
hit this in 5 of 5 runs on a plain volume; with the reader held in
copy_to_iter() by userfaultfd, every time:

  BUG: KASAN: slab-use-after-free in al_enumerate+0x2f/0x150
  Read of size 2 at addr ffff888049e53884 by task u6/9534
   al_enumerate (fs/ntfs3/attrlist.c:147)
   ni_enum_attr_ex (fs/ntfs3/frecord.c:281)
   ni_query_ads (fs/ntfs3/frecord.c:3404)
   ntfs_file_read_iter (fs/ntfs3/file.c:851)
  Freed by task 9531:
   al_add_le (fs/ntfs3/attrlist.c:336)
   ni_insert_resident (fs/ntfs3/frecord.c:1514)
   ntfs_iget5_flags (fs/ntfs3/inode.c:569)

Hold ni_lock for the walk.  Drop it around copy_to_iter(), which may
fault (as ntfs_readdir() does), and after a copy walk the list again
from the start: *pos tells how far the listing got.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested with KASAN on d70570cf8003 (fs/ntfs3 identical to c3500c5ef648;
applies to next-20261204) with our other stream fixes applied: the race
above in 5 of 5 runs before, 0 of 5 after; the userfaultfd case 3 of 3
before, 0 of 3 after.  Applies on top of the pending ni_query_ads()
short-copy patch ("if (*pos < vbo) break;") and was tested there too.
It does not apply on top of our own short-copy fix for the same function,
<20261207143019.2691260-1-piyus@iiitd.ac.in>; if that one is taken instead, I will rebase.
Reproducer available on request.

 fs/ntfs3/frecord.c | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index 16ac847de48d..95395fc52a08 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -3400,6 +3400,9 @@ ssize_t ni_query_ads(struct ntfs_inode *ni, loff_t *pos, struct iov_iter *iter)
 	 * Enumerate ADS.
 	 */
 	ni = ni->base;
+	ni_lock(ni);
+restart:
+	vbo = 0;
 	attr = NULL;
 	while ((attr = ni_enum_attr_ex(ni, attr, &le, NULL))) {
 		if (attr->type != ATTR_DATA || !attr->name_len)
@@ -3407,8 +3410,10 @@ ssize_t ni_query_ads(struct ntfs_inode *ni, loff_t *pos, struct iov_iter *iter)
 
 		if (!buf) {
 			buf = kmalloc(PAGE_SIZE, GFP_NOFS);
-			if (!buf)
-				return -ENOMEM;
+			if (!buf) {
+				ret = -ENOMEM;
+				break;
+			}
 		}
 
 		/* attr - named DATA attribute (ADS). */
@@ -3435,8 +3440,20 @@ ssize_t ni_query_ads(struct ntfs_inode *ni, loff_t *pos, struct iov_iter *iter)
 		if (vbo + err > *pos) {
 			size_t off = *pos - vbo;
 			used = err - off;
+			/*
+			 * Do not hold ni_lock across a copy that may fault.
+			 * The list may change meanwhile: walk it again after.
+			 */
+			ni_unlock(ni);
 			done = copy_to_iter(Add2Ptr(buf, off), min(used, bytes),
 					    iter);
+			ni_lock(ni);
+			if (done && done < bytes) {
+				ret += done;
+				*pos += done;
+				bytes -= done;
+				goto restart;
+			}
 		} else {
 			done = 0;
 		}
@@ -3448,6 +3465,7 @@ ssize_t ni_query_ads(struct ntfs_inode *ni, loff_t *pos, struct iov_iter *iter)
 		bytes -= done;
 		vbo += err;
 	}
+	ni_unlock(ni);
 	kfree(buf);
 	return ret;
 }
-- 
2.34.1

