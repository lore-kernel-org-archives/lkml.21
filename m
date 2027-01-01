Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798795791;
	b=1ehZ/NjVJOr7wkeUarHAFcY+6RPmzET/w8jcFwVr54hkeWUEjsXIxVwE6V7Q6NW/5+7D
	 ikH7ZRC/C5rEXB9oAGA9sdSoxOCKkru7wLu1UCZLqpDQ/b962o2FrpKLYwqE+18ScFgQL
	 0mCBu3esGTLc3EsupnLEAGBAoM4mQVwgzohIvAlFJwcdyBqaGtvPDnNvp/9OtXR7j+Nfe
	 vyg7ZbV2hnkd4ELEM+aPYsAEdzXw3SaFnuqxGF+ajZwkd+EC4mciOIOYvJOaNLWkW4NxC
	 w6eMOQbhd0dEIzfH+JVC4XjpMS2Fre1bdz0FBHBlrMYZYfHofDe8kOUTQjVU6UI1bHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798795791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QrvBXJiPkGjj3CuqhXvwUYv227iVrCsewsR8O9WJ+XI=;
	b=wOrCPQ8rvJoWcz/hcmTp9UMnUAzfMvjjGQ1jpyUjb59cSmPX0Hn90k6ON5aMMDfwHAaQ
	 gql1FptDglN9yd734rj9LRWUmmr4rMYEmK0d5KWj72ziEkuTr6TwFrIDchxElkJFVKwMw
	 rZejqXKg/eswdIyrm5sdZy8qAydmXDyx31znj/vwDOuyt8y7URqxLxKhelJmxOjUmPpwd
	 FU7EqA/CzLAqD6xZqiJGXeLb37jc9+68Akf65bd1OjGj8xePdmctVNGfJNmEwMCD4xeCg
	 JDCp3pCW+8QfSfEAf0xjPnFbLcDKeTW/jMCvjcdaAX7Tdun7C1IhduYrCHz7jtvTFmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0wXBm+y;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAB97606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 09:29:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAB97606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0wXBm+y
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f7607efdb3so76464295ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 01:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798795790; x=1799400590; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QrvBXJiPkGjj3CuqhXvwUYv227iVrCsewsR8O9WJ+XI=;
        b=O0wXBm+ycvD7VRM/U60vPQxxZH1pVEpEp4uoVDuuPAOGG8w/Hm4CtPaJjs3xFSjoM5
         z2QpI8gkiozIXXSVlhLMsle18IZNqjOUNtf2gctBNZTN9Bb778KuWgUwEB7ydEK1Q/+C
         VZu/UmNS392FOePNL8Lur2EHpajAwVLBOV7SvX/Slp/36Amf2mxg5FA3GdykLrSScCDm
         oMr0nYAY4Q/SpftqTmZoi0dC0qUKW99FcRcLOVXYtDNXWYKpjLkmtKxv6+rG98yKY82K
         UKdscYiCE3leyTvDqqdIZepnMw5HxsbQH/DU/ZFV0yLL9m81J5Hv7DmlgpJDMryr3KzR
         rt6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798795790; x=1799400590;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QrvBXJiPkGjj3CuqhXvwUYv227iVrCsewsR8O9WJ+XI=;
        b=cM4+fv+WR9JFEoNirOXZp9hgfzTsyqIIECJGIq2K/zA5WZ3zNoiQe7crXRR6n0m35w
         pzu6jbqwcNsAIPYZTQavSXv762J9g9UhXdUDo1W4d3C1kZM+zfpmKed/YRiQENvXhuWp
         XPygCgyBIVco7J+XJs94oNevpnA7uFXCEXMGzCVYGYp6Lbmbn+ShFP+oQXRMQcFQr1ij
         MtVZnmizKezUSjLxLc/pA71QnxO+GgjkudMn7zb2zrHazy3pjWSDEkaRo6R0WX/Pa/oN
         VvMW4tqYT4pBaMG6wWghdnTQeRuTihXtSqRX3xRuxyBOhJLfI2NgrnW0cnojFDh0oyya
         TeMg==
X-Forwarded-Encrypted: i=1; AL+hErG9koJ0dFJs6WJ0xqesSOEy0aNKB+KMsPbqcXwCqBt0ukWCqmylQxi1rpm9Q5w0wS7FWEbNbvaWC+p3kes=@vger.kernel.org
X-Gm-Message-State: AB4q+uH39pnaps6mQo/m87zsGTZmg6ptZkW2ZDFUFwGFPqmeKU79LBXK
	14WWDJlct8fQKw0sWwFsnFpxfWATv5y2Dvv2Lr1zJxBYtdRlZv76+FuP
X-Gm-Gg: AZFdTZcTfuAMsx0zMwoyAK1wxhHbZs3EyLgfw60BV3RH6cIxjQ9G6rMvVogFFXsxQNp
	L1K3vg+XYr7rtcZ5dWjQY2+62aUPs/CTwF/E/S3IE+WVTavI8xpztTPuhlcaOSalqyCGBc3fTA9
	sXiaN06c+Zv0FOaBNJ9V2723ZPlgj20yqXz/cDndwzvRgFdtqopU7I0GtcdevyQ4nbvQSAXDdc8
	eczyPUNkwx/EnVW2j06alow/GTzZdma2g5LnHP8TkNHegthe2ojK1ExZ3zu5qXh+/kxvMueewx/
	mHhHWqdL/cMEOQ1JJHJkCM8NkSG4cqQbKkqAOAYC5e8uC9dtKRtnTBdW/ym/qeHZIxxbi9c9ZeO
	Kgwp8yzspC8ehVfLg1BnndUiyEVhgkwHPaBRdjW1CX1Wr6n+V4ACwP4iSt9zkXAxHYdsBiE0Ieb
	aoGqbnNIq5rpB6aiYzBvxpSIHB1ZzYs5OOuDaUaU7Lz23PtPm9MPnEdGYXG9qXhllSU9QWa5XCq
	uLTokU5XABmH72Foe8MNpXK1PCrygSHCo3eGeATYcCMynyOL0TyObkD+IMiSDyiVlQBJpp6F9pZ
	QMX1yqVD4zjtXcX6NKGMbOvYqtV/xKqNtH+Itr+C96DrCY7ltOMoxeuQJLMLr4ESqaQy/TmoDN6
	ZegOVuKT0Vh6OOVg8L7YQ
X-Received: by 2002:a17:902:fc84:b0:2f5:7e77:c149 with SMTP id d9443c01a7336-2f7722fced6mr260217655ad.17.1798795790165;
        Fri, 01 Jan 2027 01:29:50 -0800 (PST)
Received: from localhost (60-248-16-127.hinet-ip.hinet.net. [60.248.16.127])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75509fb9bsm232793025ad.34.2027.01.01.01.29.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 01:29:48 -0800 (PST)
From: Chiachih Wu <wuchiachih@gmail.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] hfsplus: drop the page cache in hfsplus_delete_inode()
Date: Fri,  1 Jan 2027 17:29:39 +0800
Message-Id: <20270101092940.89283-2-wuchiachih@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20270101092940.89283-1-wuchiachih@gmail.com>
References: <20270101092940.89283-1-wuchiachih@gmail.com>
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

hfsplus_delete_inode() sets i_size to 0 and frees the blocks of the
inode, but it does not touch the page cache. This is fine as long as the
inode is evicted right after that. But if hfsplus_rename() has removed
an existing target and then fails, the dentry of the target stays, so
the inode is still reachable by its name. Its page cache still has
buffers which are mapped to the freed blocks. A later write to the file
goes to these blocks, which may be in use for something else by then.

It can also cause an endless loop in truncate() or when the file is
closed: the write through the old buffer does not call
hfsplus_get_block(), so phys_size stays 0, and cont_expand_zero() never
gets past the first page. If this happens in exit(), the task can not be
killed and the volume can not be unmounted.

Use truncate_setsize() to drop the page cache before the blocks are
freed.

The bug was found by fuzzing with Papora. Claude Opus 5.6, an AI
assistant, was used to analyze it and to write this fix and changelog.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Chiachih Wu <wuchiachih@gmail.com>
---
 fs/hfsplus/inode.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/hfsplus/inode.c b/fs/hfsplus/inode.c
index a0d0167fb..95720be72 100644
--- a/fs/hfsplus/inode.c
+++ b/fs/hfsplus/inode.c
@@ -547,11 +547,11 @@ void hfsplus_delete_inode(struct inode *inode)
 	HFSPLUS_SB(sb)->file_count--;
 	if (S_ISREG(inode->i_mode)) {
 		if (!inode->i_nlink) {
-			inode->i_size = 0;
+			truncate_setsize(inode, 0);
 			hfsplus_file_truncate(inode);
 		}
 	} else if (S_ISLNK(inode->i_mode)) {
-		inode->i_size = 0;
+		truncate_setsize(inode, 0);
 		hfsplus_file_truncate(inode);
 	}
 	hfsplus_mark_mdb_dirty(sb);

base-commit: 2c73838e66db9c6fd50f85cda6d1b1fc26b7ae83
-- 
2.43.0

