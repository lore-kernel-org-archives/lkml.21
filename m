Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244873;
	b=35DCt6VY2hodNn2Qlv8N0446gbR30kR2mJuWGglizAWUmxyCCAIH3dVIUfNBRlsp86xU
	 QJbiIFzwWMAFCCfBVTzyIQ9beMvvKo/Dmkq6wUQt5NTe/fBuaiDqXT8D0hfiscWrQYX/x
	 I6zrBQ4MqVdPGU835/X1aBn/qpETgavELrM9zvqaF/u3ny50txBw7AYd7A8G53eHcxR1a
	 G9a1xHJ6V3oIwD+CzoQPL9rsJpwZ7RvJneh9w13PNAI+qKnhNrmwENghyJEEjab1X0XgP
	 wa0oFAtYX9QYoIAOguLPOBYXSF9D0Vx1iQ6GUomWPAw4UIrxW6pTIl9OKhutA0E46fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Chj1uH/4+se5FVgEBe8Xu0IvOH26rxhnOorOhiuVKF8=;
	b=ke5xPVsdGjZ+M5CoQ1iaLwKZPCQ5FBSazZl3GBIMq0AQCn8Mv8tUe5DmxlBZkmq2Cq7i
	 8HYjiLbc1udc7a1lqUhUWgwnq2tyqKTe5JUQAhrkvIJz/Y4so0oKsnv09v6rtnq1fvjrF
	 5nTHRAJW9wFHqnqkxcmvRotD4F1YCDsNePVlaMl5rtMLrCw/thti0XNzAuuC7GXvklxYg
	 rt6W4iMbJ58dLIx2bAaX9H4s8+ykpA4/a2RURcERzFjY3ujneC0/O2dJhT+M08MF2rruU
	 gY0HcKlSvOCjzLICBWzwLe1Ad1Q+dKhtQSjkp168IPY9fqhke9zvoVI7JjUt65Fij0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndiLnPe+;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 329FF606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:41:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 329FF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndiLnPe+
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5198302d38so460172366b.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:41:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797244871; x=1797849671; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Chj1uH/4+se5FVgEBe8Xu0IvOH26rxhnOorOhiuVKF8=;
        b=ndiLnPe+9C/aOjmPYrKm1htBr9yaqgmyzsflEXzZihGzg3JPKwQhqpuPtQas7TfCn1
         gk52mYX28ycls1LBuy6r1O5Px+Ms1ZM7wlAzDrbQ6ZJePHRUDuYhu4LQSHgXZb/aRDkQ
         mxgxD5WKQQLsej26UbN6y2Yh5s3HuyrLsUZ1npMU8xX+2ObMoW4N/M8Ri1k96lxtxewL
         kJDTyd0+wlOF/27S2NKrIAhfXoK2DqCphK0+5K6HwPAfL8c7Zy0uG/3I11Hml7wbt7rx
         TbD+eiSFKxvvp9CdkEJB9PL+bzIzeCSQ6PuUNsGY4AdEAHetIn+5lwC3oTwTL8rujWDQ
         /Xug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244871; x=1797849671;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Chj1uH/4+se5FVgEBe8Xu0IvOH26rxhnOorOhiuVKF8=;
        b=OyfU+phf1avyGmVXnVDQnAKpjIk4n/ePAqERUrYmW0G+SoTaH9Y1MtsWsAkrII9HPE
         wSBueQ7vPaCtdtey8HCy/68/x2lcYyw419Ii+Fn/ED8ykJLiP54hoJy+az/VzHci5Jhq
         /t+Nx5H1pCwnImK1ts83t4g2hZ5Fqo2zVSPfQRN/lwOWcLeQJZTK5N3bEMvxx3xR6Fal
         0MxRvEyMY9pKMqqYRRzdMqjQv2uLShogC9ZTTeKUsreMUcwzdHxrZCfZyF1UFX2seOFj
         h1nx8XcrRoLfy1L89OdbkVtJ1AFx7CRPAckzU3Y0JLQvl7a7AvV0Aov3dwIb7jV9MwpD
         0t2g==
X-Forwarded-Encrypted: i=1; AL+hErFqjfDHxv3OWn6y145aOXuIzu87okvrgVSCyZw6prKwMKamlutraUPm5MlQ11pFDDLaf5o66M/uk/ImiA8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnI4woOqu0KuNSTR9eDB4fasxf1zoLeCtw4xDydlBP2W80hVhx
	TLzZHmAA+WOPTZl3AR99VKEx3Eh29FTtc9fzZ9jYbJMPr5zgQlzcKPJI
X-Gm-Gg: AZFdTZfZgnPF5M9VFJ2jPzevH5HuX+egnRl8VX2XHdE1+SiugAaVQ0cI1pqPnVFSiFF
	2+2kIyKEbmdLYmD54p4I2c3oG0KY2daRU3xA8ufzacY7wSnW9oMyrQdoZM/q0FJ+y5N7TW+xoHF
	KBkLY1WPCijR6+6IfUWvI0ASdUJEalKTI6oOOCrYOiR776JaLQREt8QEaf5oZ5yGbRtEz5jsYTJ
	PyWvergxKrYEumq7a1GF+6Gf+w1q0ELHjnY2ddLiJ3qFdBIF39dQ4z1wU7D7vPeeEATAdn1BTz6
	KkzaPR34OgPUtv0p0kQ0xCSCa64rwPvctgVmoXz2ruM1VJhJOTRYXQ5Nx+wpb+LKpuLNR+6+usZ
	bOa5U35i745lsvr756encAgX7V9M8o4KtOgD8LfSU1nG0Sc6JydC6i02AxNRASpxD9inMEUFP7H
	srOi99rylQNpe+JcZUzOWrI6jNmtDRl6uPhe/SUnY69F8iel+I3J2YPKlFQplWoR65hL4NRXYlf
	nrQn1YIgx2NJEsVARJ+740cIO11WtsUaY4TgYKIIUuIuH33Q7jikqoMlVGvpjhSc2fB/AW58TRa
	2gFWHO4oZ8M1AsYNSuy98PTdA7hjYtXY24F/t4isM/vf4Gd1bjnDN7EbcvU/ww5n4dDmafdBo/2
	hF9hEc5N06BEsgu/PYw==
X-Received: by 2002:a17:906:7307:b0:c55:53cc:a873 with SMTP id a640c23a62f3a-c55edd724efmr440732166b.38.1797244871286;
        Mon, 14 Dec 2026 02:41:11 -0800 (PST)
Received: from localhost.localdomain (173.242.112.181.16clouds.com. [173.242.112.181])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788f61sm162985166b.18.2026.12.14.02.41.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:41:10 -0800 (PST)
From: VeroFess <coderzeng@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Werner Kasselman <werner@verivus.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/4] pNFS: Bound GETDEVICEINFO page stream to received payload length
Date: Mon, 14 Dec 2026 18:40:56 +0800
Message-ID: <20261214104059.215469-1-coderzeng@gmail.com>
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

From: Haibo Zeng <coderzeng@gmail.com>

nfs4_get_device_info() allocates max_pages unzeroed pages with
alloc_page() and sets pdev->pglen to max_resp_sz so
nfs4_xdr_enc_getdeviceinfo() can set up the RPC reply buffer. On reply,
decode_getdeviceinfo() records the wire length of da_addr_body in
pdev->mincount and checks it with xdr_read_pages(), while pdev->pglen
remains equal to max_resp_sz.

The blocklayout, filelayout, and flexfilelayout ->alloc_deviceid_node()
callbacks all pass pdev->pglen to xdr_init_decode_pages(). Because
xdr_stream_remaining() then measures against the full receive buffer
rather than da_addr_body, a truncated GETDEVICEINFO reply lets the
layout decoders read past the received XDR payload into uninitialized
page data.

Set pdev->pglen = pdev->mincount after nfs4_proc_getdeviceinfo()
succeeds, once any RPC retries have finished.

Fixes: 661373b13d04 ("pnfs: factor GETDEVICEINFO implementations")
Cc: stable@vger.kernel.org
Signed-off-by: Haibo Zeng <coderzeng@gmail.com>
---
Tested on 7.4.0-rc6 in QEMU over wire OP_GETDEVICEINFO across
flexfilelayout (56B), filelayout (44B), and blocklayout (36B SCSI
volume). Valid replies saw pdev->pglen == pdev->mincount instead of
266240 and decoded normally. Truncated 4-byte replies on all three
drivers and an unaligned 5-byte reply on flexfilelayout (with non-zero
trailing bytes in pdev->pages[0]) read past mincount before this patch
and returned NULL after.

 fs/nfs/pnfs_dev.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/nfs/pnfs_dev.c b/fs/nfs/pnfs_dev.c
index e81439779..6515a831f 100644
--- a/fs/nfs/pnfs_dev.c
+++ b/fs/nfs/pnfs_dev.c
@@ -148,6 +148,7 @@ nfs4_get_device_info(struct nfs_server *server,
 	 * Found new device, need to decode it and then add it to the
 	 * list of known devices for this mountpoint.
 	 */
+	pdev->pglen = pdev->mincount;
 	d = server->pnfs_curr_ld->alloc_deviceid_node(server, pdev,
 			gfp_flags);
 	if (d && pdev->nocache)

base-commit: ba92c8e1771d5abde20da68570e7a5b1a2c63f1f
-- 
2.43.0

