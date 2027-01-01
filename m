Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798807025;
	b=jdQElhtErfv+XVhaD97NV8ADyw0kaQIGNW4xKTKOTfWjiy3kpfKWsa23Z0cvOKDszxJ+
	 pHeNAovjFm4Vqthgf4OLEbDvjLdeLOFPvK1hGpipFOhWB13DffVQJLHUCbE+IboDMO4vi
	 8MIjdIF+qGqZgtiYp48OfsYRpyaRH4R0oOuuYA9f/xQPYFbNuS326Jxsv/Im2kMikbLCr
	 ckmJHa8mFs4FXUo7/Whogcung4RUAhQouk0VhMPQnab7Rl3ao2YJVL8B65ZYo7fL5yPim
	 8pcw2+77Q25JFTTV1n4feVVG4m+WyKFEljw2BvKvOAVHw1WyWGClYI/cKBTC5XE0O7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798807025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vUW73ThLypgNt/QWy+PUtitxRkQvW0jMjPWwwgnBhHs=;
	b=0+KFqNyj69khhuvWFZ2L98xIBv1Dw8Bgckkdl+eGyONmQzl02SGvA2r6bFkDS02r3HAf
	 pxMn5KBCelw1lRlOByHAc0mtptf/Wp+7SJUpBArQM+rGXcYAHSvYgw08YwTjN5cMFrgJv
	 LwW8zd2+0OZ6mA2ApzS/pigP3jyQlw8GxZr6p61Y6PwvAIegZlp+aPDhxelbuc9Hj84+t
	 tdUNijb2KGS7qWlb96sh/F+xbQ4Vhgq0lHWcrc0R6TyUMEABM8j+K+ZGjt/oedYFQRuB0
	 C7HbXD13BxpbI6m9D4BPbPCE0/b/JI48FceoAud64RDUrvFEAKbHeKVjXvGcQFjxuXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VKSZYMJm;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C603606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 12:37:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C603606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VKSZYMJm
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so4125934f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 04:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798807024; x=1799411824; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vUW73ThLypgNt/QWy+PUtitxRkQvW0jMjPWwwgnBhHs=;
        b=VKSZYMJm/fqIgenstRzJHrAA1HPpv6pqK3Hbwt7f8s7t3YZn7j8XxlJL3cGvuR92Ak
         v6KWLWXdavoFPZEjgX4knTj5X3eRRhnL4x95RIIhvfUh+EYQ5Ae3UDLNGI+5CksdqUYB
         2kijeY9pGY6Eo0RjMTP+zMNk3S0RNAoy8DOVRH5rIU5ceW7SFqm9S/a9TB78bWPjt5Xe
         +PJl5gkPZov+vz2h/m2T5EWGRCW5zpirkaNpjvBXLNJYLzN89d5HhhXYGCAczmEja76h
         1QhOyJqX7VI5kha8H13gFeRLtfTZxjbfvuXKRQfi03oHobscmvWmYboeXvFzuJ/ONdZc
         CvhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798807024; x=1799411824;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vUW73ThLypgNt/QWy+PUtitxRkQvW0jMjPWwwgnBhHs=;
        b=furXrzfGMudVbTrl5SYpPyOuFDioZwPKM46EETwrP7bXAXUi5cbJk02UdtvOTkeKbO
         71qY09MCMu9HH6ElacNLq3dbmdsBUsqDwBc8o2VVliRMGSg0UTcjqiMhDliUAprQHSZS
         18Afgx8DgNbnjeumUNliyT6apPB4sftW7lZhkCWkQxzRqKJQr0Ak/xrxmFxiyvYaj/b1
         U36MGOXMe5ZA3kSTc7ye4zVrOvzsvbN9qsMoygT/EbFnVIk9j1fuM4Jfc0Hv1KPvpTza
         +qUQeOMmx7l/aQJerhD7q6Td4R+KQIo4//7S+x73uyna2HxR6naxHqokEQDOzkUo7Nj1
         ZGRw==
X-Gm-Message-State: AB4q+uHa9wZILXqpYiR14XJIDgzlnMmnQwi3iZe5/wXTtEzpb5shi6AC
	F+Q3EaHX4KvtoCYZ+3zcdOYtuqMarRt5GFTZicXpRPcYiAgep8JyzgRD
X-Gm-Gg: AZFdTZcTQVT2ixljO791ygdfN7N4NqYYfdmSL6Mtsq/3Gm5RoT0NeByrCSoGEZwwt2P
	taUT1ZZyBbUTGL9OgYWNW3TTZNpcIWztzOJI4zaSsFED/IE0k8R+7cJpvipr2CoFSKePTWBtC7w
	HHiELvIY05X/g3smF+4R/2xEeTu8lQGdcDgVpxWhPp8VK0RtULvasmmZgNeX3NHRLgTDQVUQCgV
	LJQQwi9t5DZ5zw7KQ/Gzzu3j/Syq6u6qUKENP1ndor0DGbAwJP9RvbocQFfTvm8zSTtuZM1kIHK
	NCMKQK2pzLaKEudyOJZqadV2QhYDrF7Z+n6yf+i8r0fb8GxYWjAtfhB1rQsehH+m+Ck0MiDcSh8
	4kiP2AEr9VDLfHLsdnRsBf0nEJuIwb2+A6vR7Z4eispZLoV7rStB4eR5HECpF1kM9ltT8y/CgCD
	IKA3zo2YjNAKoHknPIWaKJsDQ62CGCMv2L2FK46L3knSe8W1ZaS2pfgeAS3gOrUdHsTa7O9CGYt
	youP9DePQNbxaG3spaKKXlgIJwjAr8/0JSymk5RHTR5iU7HixJTAiDX4ZPmJuRB6/nv9+4MNLo0
	WOoGzwG+tTWK4yu2sGdKCMphTLeKS2o9L9wNpf2PjvdGccqKRfZlTOB49eoRwrFnHLZ/v2MPXg4
	HS8JmoEPSzna4fEs4y+lB8x8Z218X+iMPEg==
X-Received: by 2002:a05:600c:1381:b0:4bf:3b66:7039 with SMTP id 5b1f17b1804b1-4bf3b6671a1mr213738195e9.10.1798807023827;
        Fri, 01 Jan 2027 04:37:03 -0800 (PST)
Received: from localhost.localdomain ([176.234.115.77])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm1015938805e9.5.2027.01.01.04.37.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 04:37:03 -0800 (PST)
From: Eren Sen <contact.sen.eren@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Chris Mason <clm@fb.com>,
	David Sterba <dsterba@suse.com>
Subject: [PATCH] btrfs: don't skip a dir index key when logging a directory
Date: Fri,  1 Jan 2027 15:37:00 +0300
Message-ID: <20270101123700.35109-1-contact.sen.eren@gmail.com>
X-Mailer: git-send-email 2.54.0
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

log_dir_items() finds the first dir index key to log, releases the path
and searches for the key again. If the key was deleted in between,
btrfs_search_slot() returns 1 and the path is already at the next key, or
beyond the last item of the leaf. btrfs_next_item() then skips that key.

If another old dir index key follows, we log a deletion range that covers
the skipped key, and log replay deletes a dentry that nobody touched.

Since commit 30b80f3ce0f9 ("btrfs: use delayed items when logging a
directory") no concurrent change of the directory is needed: the deletion
can be a delayed item from before the fsync. With the files a, b, c and d
from a past transaction:

  rename a new file over a
  fsync the directory, while its delayed items are run
  <power failure>

b is gone after log replay, but exists with rescue=nologreplay.

Use the slot found by btrfs_search_slot(), and go to the next leaf only if
the slot is beyond the last item.

On an unmodified 6.18.44, with other tasks creating files, 2 to 7 of 1000
such operations lost a dentry. On 7.4, with an msleep(20) before the
second search, up to 299 of 300 directories did, and none with this fix.

Claude Code was used to double check the root cause of the problem.  This
patch was tested by the test cases it has written. Also Claude put together
the final email.

Fixes: 8bb6898da627 ("btrfs: fix directory logging due to race with concurrent index key deletion")
CC: stable@vger.kernel.org # 6.1+
Signed-off-by: Eren Sen <contact.sen.eren@gmail.com>
---
Also reproduced, with the msleep(), on 6.1.197, 6.6.167 and 6.12.124.
fstests was not run. I can send the reproducer.

 fs/btrfs/tree-log.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
index a27fbee..094a097 100644
--- a/fs/btrfs/tree-log.c
+++ b/fs/btrfs/tree-log.c
@@ -4332,7 +4332,10 @@ static noinline int log_dir_items(struct btrfs_trans_handle *trans,
 search:
 	ret = btrfs_search_slot(NULL, root, &min_key, path, 0, 0);
 	if (ret > 0) {
-		ret = btrfs_next_item(root, path);
+		/* The path is already at the next key, do not skip it. */
+		ret = 0;
+		if (path->slots[0] >= btrfs_header_nritems(path->nodes[0]))
+			ret = btrfs_next_leaf(root, path);
 		if (ret > 0) {
 			/* There are no more keys in the inode's root. */
 			ret = 0;
