Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796499796;
	b=Gq1KpsBe/sZsOaOAFdGkk6Xl+9JdJO7cCP7i/2ZsHALgwwZkh77qPF9Ht1dGpWIkg9Vw
	 RkcnB64i44nrcYd5QFv2ikF0UY/1HVHbLtAJ235fPNPPH3Hc9H7bTz8ccp22yXChN2WwK
	 EA2BWQ87c9Rb/09PzZto9htVsXm9V3haNuMUkiKSOZyNio7yckJ7+cv+rhVjGgmN4ToSR
	 Eqf00qZ2Uuw0I0borJw5Xf30mm5bjOhwduEb2sqcLhc+2c8MAWLiuoN8E2//9fOpNt9wD
	 ADEJXWiEeJ/wHWnC59ElmpCq0hh8jkdg0c8zXURjLnWcPAl1T3viTKnKpT90pIiOQBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796499796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P7PePPR84IwmeXIUdecbGZGwSIpY+Q6updy7uvl+jpY=;
	b=oDTUUDq2GoxiHDbgcz5Y78rhddLeMPKX1MwyJi7T9vrzFoaoHYr3xQYCwXCxSshk1Zyb
	 Wr3TQd7IKII9Yq8Zknd2EYtk1DmOQi3Puw8yhNeIO10UZwBrzexuCA1aSrc+ebEzfsWBA
	 //CheZCsp1/RpwkNu/pWgbw9lLiaD2aEkW891Yr79WnXqGMz1sacyt+/ReHioXfRpPL/X
	 sBOAIxmQ3whFj/qi2xjeNmBrrrAme6STeQGz8zg/pxgml1rM02mj0oumR6gOZHTu9b7Ug
	 yFI0kh6gq4SpfW+98/RnpbUFRWq1FtjESpSjwzco9hegAI/mowCDmQtkvFjuTQkUkKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=MwuQKDze;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99903606A336
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 19:43:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99903606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=MwuQKDze
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38692f62b22so4263986eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 11:43:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796499795; x=1797104595; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P7PePPR84IwmeXIUdecbGZGwSIpY+Q6updy7uvl+jpY=;
        b=MwuQKDzeBJ12Re4I0MCMQmOJ2lTnL6fsqyJSt1Gz64jEtKOmLdRsE/JO/DPzEn0B9h
         c838sgi4IiUpqbrOAL6EAJod5E0VhGt0q37GbSo40iZM+k7+BFqH/TsKAFKoIpcVLgtt
         uyJL83nuXlMNKicwVwU2ppnKyGu1szCx/qc/Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796499795; x=1797104595;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P7PePPR84IwmeXIUdecbGZGwSIpY+Q6updy7uvl+jpY=;
        b=ajTzTrNs51dnf5UY3i6ebWnrYzLW/hJQTIsABy3LKyZLav4REBGGugUrAbx7PNdYRD
         Bolgpgr6JL90eyo5HSAq9XKy8jUQ1rB0DEpvXNki4ibJhwM9fNN01CbaMyLSJIlXRcgd
         IFL0dZ5WfShHIrscYkOw4JDRAVbJOwufCFSgPzpyaiqedoM5oYHqWmb+1vmEcWjcR3vD
         2o+pzmx7iIhGHKgZGOsqbO8VOm9LGkkYWhZ77eLMSLe4QExIriknKgYgDIIjjE5C+/rY
         ZK2t6PL2x296ExHE6139XEGQ3wcBRzW3oBWoI4qTu6ynOn4YeenlIVcBNUpmUJl9ty6M
         FE4A==
X-Forwarded-Encrypted: i=1; AL+hErE5oEyMrLAL0jJ5Je3qZBKe/3VRvUg2I7W1OkysFxz8/PSoXxc5LKW4qU1USzcfqgeGszykFBw/iebhGRg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE89rlznhVVc19eYW3kwfpbvZu43tk7To7ceRfYLr2SywfbCCEi
	8KveN3Es3PpAfz0OMP4cAgMFLkxli+wmc5CulVt/u8HrQx3Ui+iWj7IIV3DoJ4UDiUA=
X-Gm-Gg: AZFdTZdciOGnil/eiR+wpUkXlLlf7kIIHh1TwmDDKJd0fnply6/1NeKULNbcLUZ70I+
	0vefMGPWB9VkVn3GGE4c0bjYhOTzAkfPJJT870NtmUNbysc8p0e4hRiSTqx8t8po3mewfjKeVCh
	YKT/RMm2jNQdMYociuCos8NSnZ5cdL0JRID3lcdX54zfrzO9F7Col8889WKwTtkvzanX8kvi/hx
	z6GSTA2dACgc0mr5rn9hj4DHfJ6WZOxL2ZhdBXmEZ2Qu2l6l2Bdz33YqPNmTZzSl6yHzx+LqNNU
	k/KLCXO//7FFSimX9bXVe3K4xAIeiGoTYMiFLgO0Z5g5h0wFkfesRFLHzficiISd6b5hCNvZTkU
	4m+PBJ3g8+h9HlfC1jUyuFWGPALjWgTQr/fEo3C6KPMcnXznlE5V7pI40Ft2dpWJdPovB85Zx7+
	OUqM1SFzHNiDQsQphutX0XuPmdItb+Mh3yCT+BZYWstyf8Hge2kqdikDjCg+W+E2ir9rEZQRW6I
	kB48H9a7sAUGxcdAMeF6x4HKzmP0FH1V+N7TB3ZwzoxnFNUjAxMxHuPU+hK8TccZbPeCGpMr6qe
	/xzatopcDwQ999rMp6dSgWZ8pxiCKkh/WsKtIG8251Qb4TjHnP6sJXZNbPl8dIkKZGAWQpkUjFx
	0pbBXcGDAIZ7/qQ8EIzb4c5af2oyBe9j6Frt4kgoroxbrcFrG00ONAiGSvrHMvGCP
X-Received: by 2002:a05:7301:2690:b0:351:2958:1740 with SMTP id 5a478bee46e88-3875220a334mr5946191eec.37.1796499794779;
        Sat, 05 Dec 2026 11:43:14 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm24144830eec.19.2026.12.05.11.43.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 11:43:14 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	samba-technical@lists.samba.org,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] smb: client: refuse strings longer than maxlen in cifs_strndup_to_utf16()
Date: Sun,  6 Dec 2026 01:13:08 +0530
Message-Id: <20261205194308.493629-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cifs-utf16-long-path.20261205@iiitd.ac.in>
References: <cifs-utf16-long-path.20261205@iiitd.ac.in>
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

cifs_strndup_to_utf16() sizes its buffer for at most maxlen bytes of
src, with cifs_local_to_utf16_bytes(src, maxlen, cp), and then converts
src with cifsConvertToUTF16(dst, src, strlen(src), cp, remap).  When
the path is remapped, as it is by default (SFM, or SFU with mapchars),
cifsConvertToUTF16() converts up to the end of src, so a src longer
than maxlen is written past the end of dst: two bytes for every
character after the ones dst was sized for, then the terminator.

cifs_convert_path_to_utf16() and smb2_get_dfs_refer() pass PATH_MAX,
and the path is not bounded by it.  The prefix path of a DFS mount
comes from the target that the server's referral names, and
cifs_is_path_remote() converts it.  A referral to \127.0.0.1\s2\
followed by 5000 'A' makes the client write 10002 bytes into an
8194-byte buffer:

  BUG: KASAN: slab-out-of-bounds in cifsConvertToUTF16.part.0+0x1cb/0x8f0
  Write of size 2 at addr ffff88804d906002 by task poc/9451
   cifsConvertToUTF16.part.0 (fs/smb/client/cifs_unicode.c:562)
   cifs_strndup_to_utf16 (fs/smb/client/cifs_unicode.c:628)
   cifs_convert_path_to_utf16 (fs/smb/client/smb2misc.c:539)
   smb2_is_path_accessible (fs/smb/client/smb2ops.c:984)
   cifs_is_path_remote (fs/smb/client/connect.c:3875)
   dfs_mount_share (fs/smb/client/dfs.c:236 fs/smb/client/dfs.c:274
                    fs/smb/client/dfs.c:291 fs/smb/client/dfs.c:385)
   cifs_mount (fs/smb/client/connect.c:3942)

With three-byte UTF-8 characters the first PATH_MAX bytes hold only
1366 of them, and a target of 1500 U+4E00 is written over 3002 bytes of
a 2734-byte kmalloc-4k object.

Refuse a src longer than maxlen.  The callers treat a NULL return as an
allocation failure, so such a mount now fails with -ENOMEM.  Without
remapping, cifsConvertToUTF16() stops after PATH_MAX characters by
itself, so there was no overflow, but the path was cut to its first
PATH_MAX characters and sent to the server like that; it is refused now
as well.  The other callers pass strlen(src) as maxlen and are not
affected.

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: 2503a0dba989 ("CIFS: Add SMB2 support for is_path_accessible")
Closes: https://lore.kernel.org/r/cifs-utf16-long-path.20261205@iiitd.ac.in/
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on ksmbd-for-next (d70570cf8003), whose fs/smb/client differs
from mainline's only in smbdirect.c, with KASAN; this patch was the
only change between the two builds.  The reproducer is a minimal SMB
3.0 server on loopback whose DFS referral names \127.0.0.1\s2\
followed by N characters, and a mount of it:

  before   5000 'A': the report above, 4 of 4 boots; 1500 U+4E00 with
           iocharset=utf8: the write past the 2734-byte kmalloc-4k
           object, 3 of 3; 5000 'A' with nomapposix: no report, but
           the CREATE carries the first 4096 characters
  after    the same three: no CREATE for the long path, and the mount
           fails with ENOMEM; no report in 9 boots (the first 4
           times, the second 3 times, the third once, and 4100 'A'
           with kasan_multi_shot=1 once)
  both     100 'A': no report, the CREATE carries the 200-byte name and
           the mount fails with ENOENT

The patch applies to cifs-next (9b62aa64ed00) and mainline
(c3500c5ef648).

 fs/smb/client/cifs_unicode.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/smb/client/cifs_unicode.c b/fs/smb/client/cifs_unicode.c
index 264595633b1e..fe458c1f1652 100644
--- a/fs/smb/client/cifs_unicode.c
+++ b/fs/smb/client/cifs_unicode.c
@@ -618,6 +618,16 @@ cifs_strndup_to_utf16(const char *src, const int maxlen, int *utf16_len,
 	if (!src)
 		return NULL;
 
+	/*
+	 * dst is sized for at most maxlen bytes of src, and
+	 * cifsConvertToUTF16() converts up to the end of src, so refuse a
+	 * longer src rather than write past the end of dst.
+	 */
+	if (strlen(src) > maxlen) {
+		*utf16_len = 0;
+		return NULL;
+	}
+
 	len = cifs_local_to_utf16_bytes(src, maxlen, cp);
 	len += 2; /* NULL */
 	dst = kmalloc(len, GFP_KERNEL);
-- 
2.34.1

