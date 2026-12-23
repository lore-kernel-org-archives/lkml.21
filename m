Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045316;
	b=f1C+aOKNSXizpoX5zquLL4Ewubhd6HzUaGR9oqSmkj3+JCQHijv8XOX306R8oz8VaagZ
	 ogReHaZ6WiWnHZCalon2Jn1+cgbNn69fmRCOLt2bfA2m0VuCsDO1ffoYH8Sm2zW13KMjA
	 r+iEurbBIUoT7n/rnfL4ANAW1JApW6vtRn6wZaVVamlkbGrV21aUwstR3jcGFaikUxQOT
	 jCTxxVG/hmpsmSZOPIiN3RHKKlYeIFCcbcyyAC3k9igQ66/V+zmnsHf40o96ns/B6IbBb
	 y7LJujlXBQeBItW9I8JKD13fubT7adu6a14DwsFFyYFcCHjMUUHTJJliMJNE1JArFXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+cEC8umT3KaVmoRjPLYY0xsQ7bP87sAoL5U+tePCEBU=;
	b=5slstFOOjPzs021MBgYrJZRQDJDqgFAqMIXC3u6U8hSybBE9McWL5VZbAkbawqkZL50U
	 /obCdhZUEMLdKhGGyValofsgijLN6rHfoOKvgGq9hkF8ivqmBch9opTF6F5aAIVMTYxVZ
	 vQNGJcnO1AHbEwUPQFdfD1vOtLFzwUOhMm6Pd9WmKiESrKjbToFV/rfoSVmrcplQC9B2r
	 3BikERRm9J6EcbKmPnTSvKFKYtWKmdsfXbk9stjN2ffsPKHZxn0CAwCY0Z4y4AG7wF9kN
	 LY1DrVeeQQtMUynMTnzBNGTpKNuK8q+KH84xfgHma1lO0fHjojQFY7gwgtc/qgJDQqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XblsAxpi;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6475C606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6475C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XblsAxpi
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a456f1491so2393568eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045316; x=1798650116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+cEC8umT3KaVmoRjPLYY0xsQ7bP87sAoL5U+tePCEBU=;
        b=XblsAxpiAwNsBmoWll8xmMCOL7ZoeCBwZuHdxQlcztN2X79y6UuVbcxWRnK8xhfJev
         9FzeHqHGpH2md5MpmUE8Px7qX9xAJYDaiEv6AtYGSn+D99YXoTgpWZcBxocjwsZBsyGA
         LaDZwIF8s0wrHS2SDA5cmV57JCfENHTpLlDVI2M6xFN1MSBh1qItDroVgGTL8aD18Uh5
         cRKzkD9A8IW03RnT6pcwM+rL3gQeYy0fE6chrtXsmUrNXyZglFGf8OcwGHbOSEXQzhsr
         YF5Pinbl56p2BBuhltr6TUSEqKtrQPH+OcUQZwo0UpbHvo3TEDLG1T2KdtRiJvUflDf2
         By9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045316; x=1798650116;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+cEC8umT3KaVmoRjPLYY0xsQ7bP87sAoL5U+tePCEBU=;
        b=wOKp+K+wVolNgN2fzg4NF3AjRwLJHoTa8c9GtEYJKPYsqmzkDTMfVzNUbEvXy36g2r
         1yIHHCKbUZcT0IarFt0UoixgH7zrqHeBVoYGBUkO4lEkYaVUNn8gTDKGRU9fb71dT+WA
         hFvp0UJ0gVDSDaQl+vxA29PdGkzb9HJXWjLCBE5/2ovisXS8tLS7T5xsGLOfwXDF8xAw
         o1b1GAoNYsnpwfdXnZobf67XannjmHcn4wBugpNmyKUxMPvooBPnvq0rF5lpLmlxy5yu
         YM59N5tutNt/ikYI0zlrQRB9z+tLoT165LKLNoVMK0qTtyRUGKDwYecpcYlL0S/g+0GR
         nfcA==
X-Forwarded-Encrypted: i=1; AL+hErFcfhtPMO59YotESCbC1595cZRkTNqMPOMYjQ+qSAJ58fxGJejP8mHjECfMTYvxgmDt3TEI0eqnQMiBYtA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1F+HJ01U0csCTkRlrQ6cocSHYxE8mj9sEB/EGKmx3YIPhpiZt
	TbYNDQR1DNcBwc33aXmXA4c4e4cH0oMoZ4fSyhnyvqaCIE4RejM74zSh
X-Gm-Gg: AZFdTZdsgh4MeAPz/Z5PiUOuDHYyYhV5nZMyo/zhgM0/QmChvWtsuO0x0BlrzWoGVuS
	7NQYvti5knpsxkpqHBfw+uRRg27ICzWJfgtDrVcp5zCswRQCy1KQoXuZqPw+vcJRThKQxJrOMIa
	/LdqxR+CXm+nLlvpeGmeDOSlWWFkYWrxLyqGTcplFy4+U4OyNdPQoRTNBwK3Ndu+mmulSymvFKn
	aWEvBeWJDcHZdJXYrvbw23omHVkxg7NLPkl3pauC97wfTqeZkTDn+yLlHZ6jHr2nq0pccrRu4Fs
	sAw70JyhW5U6y+hFvfx9vZnQ0EmuKsQb8GBI6Dj4CoJW+s34HrKUJSArZj9+AMdLlxPk/L93u88
	NluzC80tSy3sLcC0RderLr6mHeJL+VdbmtdqLJ2/U4fsInpKyk3FHViRYn6aV+CJ2sXVJXV+dKD
	HdB1HMsBDhvHmycsotvwAfmtkXD/rlSEBPp56CO/fQkIIhA6VSJjFXstzPaVKyVtU9XN1fL69fW
	UVrqW+hyHxQ4YVsZCHvkuWU+JKOuS78TAhNmua13e8Bv66e8yMIsTidEvgT92hDSeJFfl9v7ima
	/oy2amDrVNQLcWWkb9leFj711YbjELyclZttucETqcApOcHe+eDMKG8YEI2oSqKkOA3alrKxMKS
	IfMi6GcLC1BMHedw=
X-Received: by 2002:a05:7301:4195:b0:38a:5951:97b7 with SMTP id 5a478bee46e88-38b148088d0mr9230099eec.2.1798045315366;
        Wed, 23 Dec 2026 09:01:55 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm4575123eec.1.2026.12.23.09.01.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:01:55 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] cifs: reject large encrypted READ response for sync mids
Date: Thu, 24 Dec 2026 01:01:51 +0800
Message-ID: <20261223170151.75573-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

receive_encrypted_read() assumes a large (> CIFSMaxBufSize) encrypted
READ response belongs to an async netfs read and passes mid->callback_data
to handle_read_data() as a struct cifs_io_subrequest.  For synchronous
READs such as the related READ in smb2_query_mf_symlink(), callback_data
is the waiting task_struct, so a malicious server can make
handle_read_data() write I/O vector fields into task_struct and corrupt
scheduler state.

Only route the response to handle_read_data() when the mid has an async
receive callback.  Otherwise complete the mid as malformed and return an
error to the synchronous waiter.

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/smb/client/smb2ops.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 54f6d54..21e9fd2 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -5522,6 +5522,14 @@ receive_encrypted_read(struct TCP_Server_Info *server, struct mid_q_entry **mid,
 		cifs_dbg(FYI, "mid not found\n");
 		smb2_add_credits_from_hdr(buf, server);
 		rc = -1;
+	} else if (!(*mid)->receive) {
+		cifs_server_dbg(VFS,
+			"Unexpected large encrypted read for sync mid %llu\n",
+			(*mid)->mid);
+		smb2_add_credits_from_hdr(buf, server);
+		dequeue_mid(server, *mid, true);
+		rc = 0;
+		goto free_pages;
 	} else {
 		cifs_dbg(FYI, "mid found\n");
 		(*mid)->decrypted = true;
-- 
2.50.1 (Apple Git-155)

