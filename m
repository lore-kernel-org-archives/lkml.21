Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916467;
	b=SvzMgeeRdNNl3p7waLvYhNYXYQgxPIaMclTj0OUg6m/JEw6o/lmAqco3pWWfYhU1ZFVM
	 AHDPdyM06Qk7pDiCgsJhZ5OygTqOgULR7u45IYgpQLc3uyGkPA/yb94gLEoNdRnklORX/
	 jqdSk6mWraSh9qlVO/3DM6YidbKP78NQCbpnJkr93j6FZNs+B2865phfOygpHtPwFB/NX
	 l4GE2hdHar5kAfJ76zhSsfIYCOHbkYALBCy7eOBzIr9LP7tIfTW94lK57EMhG5wsBXKd1
	 kLFfKRwANxCs2cfJTN5sflWfgfx/TgFaoTWckEpv+D0tWWJgisa2hREw1XuOW0gZpdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qIVcFHeGl+MOCJLzcAxsH9pbtIY85hp60HmMt8JZG3Y=;
	b=gSL6O6s+n4tCFHrMpBzWTlTyfE9aWW7yMIHBnlAw/X/VhDe7hTEvrWhuLF6QJ0CsKwOk
	 XKbASA8A6i3vdG/tfLAiPp+oXR1EMGzYPpQzoirsVhJHTXS/RWlSenfjWXfhgjfBdFsl7
	 KExP67ISu7B2QEdVPPvBC1V+3QmwSZRjzw5GPv1HEup6JaUv7vLVuAzkhp19Aer1eZOW5
	 6BH+k3moUx+rHpts7ebb9mft9WSxeuI6U3T/5O4iFSXHIk0yrUocGt3DQ6xwhN0VxonX1
	 rwMri6h7PzahCBncUtFPoRGJUOEnwqAZV12sxJuXLqDu9biKG+LXvvNlOPU/fgrJ5Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umbC3FB6;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E792606A329
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E792606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umbC3FB6
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-949657a20d7so837041485a.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:41:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916466; x=1796521266; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qIVcFHeGl+MOCJLzcAxsH9pbtIY85hp60HmMt8JZG3Y=;
        b=umbC3FB6yB9dvYFg2PDRu+kEavPixCOVOI3y46PkaURQ7sCr2i/C2TwVZQkGyKgG9o
         cSZ7a7WgKCR6z/UKuJRxU1sR51UuI68beLY1WcV4+axck9tIZpAXjSFGh521FbjwBR+V
         V1JRPHSDy9+oJe/PuMa8ftQjhANHC6uQLbEgimyy2KetyUgvhciKm5tSEUTQwO5JOiYc
         t728QUSIZLWEHz/tdXjoG7PQ4eQunYzUcCPYRIHYog6F4ebouV3RibJyHMS7n0M6ur+0
         EViq0Sn+YCBTG6/JbvaQXoqhbuSid7U/XDzfx3GIWQT0UsNKPOwGBElUbxkzzET8nQxf
         cFvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916466; x=1796521266;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qIVcFHeGl+MOCJLzcAxsH9pbtIY85hp60HmMt8JZG3Y=;
        b=YtLOcUfFfb8ccZaqUmx+OGAu7XdqPSLdM0CfE30fggMRaXazrFe4XD9frZeSKsneOM
         ANNHSc3m98ezLtSBoYohPpzTWt0U0hAfBBAW+HyDR4KeG5KAdh5hJSy8BBIlD7hep/M4
         0EgKc+eazHjFSlAWfLdJNWe9J6MnHB/xTnT9LxIq/VjBhIfBGbli9Q/Eo7lDrWZX0tU5
         29RGKnCoAnjkxY5vVXIX92ljqIzLxjGffJyjekXoEAFU6tp/hExNCq8vlTHO+aL+gUcb
         /XMCLdPFPLN1DECe2e5x/NJOW2JwfdKrbbzXGaolemCrc9zhiiLy8qwKJJPPuezBbhjh
         HB4Q==
X-Forwarded-Encrypted: i=1; AL+hErFJ50yC/pVcl4jSgJDjUWMsBZWPQcCmXDBejlNwIg4KrySBRu+8wcV8xqerH9raLv6ypEwbbxK8K6Nl9bw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9eRhY1km2ADHhjPu4ibC8LWkT47d3UeeMvo2J9hBUSThGw3mmH
	gc6DvN/fK2WikVyMFHJqo6LbOjzejo05kfBu8TpTcN6tgV05SPrOjCFT
X-Gm-Gg: AZFdTZerzpsODXX5qEB9tI2VNZLEFHRhvn1OToKRsJ9U2EGOs5CB7TqX35qXwivQfvm
	In5fTLk9ZBFtN38nsODQztA8AfVzvO5+YDs2MllDgwrEgkrJEiLH4xNj6riPM789pwvBhTd4ci1
	ElnF29tZu2Urqbf3EwO2EMp6ZxFqgtF2CYh7IB/JLLvJab7YuB3MkfnQj+nx57X1rqm53RYQ/0c
	8GsgdofbwHDQwqO+B9Go4KXAazhf1KCUUXzb5mEUAd9aIOXJdGGBcJW7AeURBB1Ny39YzKgNz7o
	ZVsxfAxHzG0nGXbg2VzrwiE1x/k5YUymiFHsZDxOIdv9lKhH0WQf0MI47JmKbIprPC1U8ozAzje
	ADkXTp1MsDbRuP8ry91pQZQu5QDYwFPOnnn1SqKtNy90Rqne2oHxllHvGMDYTdK191Yxgm/8HkQ
	YWsqHKbZb5UNlHcYFRjBBxeT7PugpU2/jvwJHTz8kulpF1RqiDtlxDCQ3DqIYax08y7a/2+Mdv9
	ALZzH2uJmbjI/e5LiwGp+WPzCLVOI8xPga086YobG419yNG2ZC4qeecVRyCGGB6eiUH2hYeqYkc
	mJRlaDQrttJl9FqFriDTHXHBADQ6JSfSwNUkjf9jR69axlCJoY8YsHRIJVlu/Tk8FMwektjpHB1
	0Yiht
X-Received: by 2002:a05:620a:1301:b0:949:3c50:12e with SMTP id af79cd13be357-949ba80e816mr5307892485a.12.1795916466455;
        Sat, 28 Nov 2026 17:41:06 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb34d427sm2160447885a.9.2026.11.28.17.41.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:41:06 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: Amir Goldstein <amir73il@gmail.com>,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH] exportfs: name open_by_handle_at(2) in the kernel-doc
Date: Sun, 29 Nov 2026 04:41:04 +0300
Message-ID: <20261129014104.57284-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The comment on struct export_operations mentions open_by_handle(2), but
the system call is open_by_handle_at(2).  The same comment block already
uses the right name for @permission and @open, and so does the commit
that introduced this line (a39162f77f49).

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/linux/exportfs.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/exportfs.h b/include/linux/exportfs.h
index c835bc64f4fa..78fb7d7a2363 100644
--- a/include/linux/exportfs.h
+++ b/include/linux/exportfs.h
@@ -199,7 +199,7 @@ struct handle_to_path_ctx {
  * @get_parent:     find the parent of a given directory
  * @commit_metadata: commit metadata changes to stable storage
  *
- * Methods for open_by_handle(2) syscall with special kernel file systems:
+ * Methods for open_by_handle_at(2) syscall with special kernel file systems:
  * @permission:     custom permission for opening a file by handle
  * @open:           custom open routine for opening file by handle
  *
-- 
2.43.0

