Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935122;
	b=BTHzcgMfMuiU0k97Jns8YZBJusSVA4GY9eyHyEkyDnMQSKPMCO3lt/fWTQMth8VI/RCF
	 3Eeh1oSev55llXENOnzFUcTHuW1CenvRUNL/AldFv44pBjaB1wZDu9Nate6OjCtrZnMV+
	 62lhf1QK4lTw75xV9C1tZvmi3T2v2UKVSRWIt2jryQVB304T3vre8qA7PBRKTDsDP2BGD
	 Ns9t1IjroMmoPo8V1Cqlef9kKyFot5ailZ/QECsoF6Y21aFaRJ+WHeJx2gsNz+H46CTjl
	 pPYhELTyfCPqrA9VskSMSMGp2JJOAi2M/0fj/QBlpZQqM9WQ48v89jVQyZ7BPh2IXXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uxyrlNBjNGPHtMeWHsiqLiNfi0WVVjH8kac2edSiBE4=;
	b=NUS0CYSfPUIWiB8jbrrd2PPfEcJYNuRPfNg6PoHerQ2zw7JY/Ax+SppB/uz2NULTUc4L
	 b6Ul/xcHkxzZtY05yyL/sJia9+KA1VRoPm9cdZoJiTo+j1g9+YggSzRBmony78ngDyNUa
	 c4KU4uOdMl7hvLUGkxmzzmLyGbkBTMEvTuI4CsMDVX58600MCiphJWQqC2kxpI8wvPjCB
	 VBEFmOFiY83Z0IuClXeomi9jS3I/ARlfBzXkDu1/a7clz51F4it4bvKxAQtjvKm8Ug2Sl
	 WU8UrLi6U0DQRD6N6Li9zS3a8+oGhexlkJKrxa6xfaQf8iNOJLG9XydFfvrU5QSwDnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XK1qMcyn;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F29606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76F29606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XK1qMcyn
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bb73409ab1so418786a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:25:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935122; x=1798539922; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uxyrlNBjNGPHtMeWHsiqLiNfi0WVVjH8kac2edSiBE4=;
        b=XK1qMcynZNRW/NVL494HNlKPzVKreAESH5IyVntnExNRmis3ds1AaYAnIhky89Jkuq
         83LZamteTxfzUapGQukjI0hFkd3aMe43HPKhvxCQIqfAVJJA0u/6KzV7WNDpUDvITLVr
         D1b9w/U/bQx1TdGiuECFjUkm/LGxCgYZfKzSE7mAJOr5labgHN6xPa5ySLCZO9epTcH1
         cGcL+rQZZf6k+QBvbrMMBXJrWe2oIDFKPn/HOQay/t6Upnf00rXZN5/C6DXdHtRZF38d
         w77dSaGI6poSIOybUAqSzOZkDCzIZwJmq8H/LKA3YCWeLsqH7DcVohLv6/XcDM/quYnQ
         uG+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935122; x=1798539922;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uxyrlNBjNGPHtMeWHsiqLiNfi0WVVjH8kac2edSiBE4=;
        b=XXv7jAYV9nZncij0+TZPQDIyckLSZRO4JAeKNO9Ri3NtUn5WDXaVLcHbaQDkvAgNtM
         kvBqFGgWRBx6OzM/itjPV0f8CckYHy/8eZv2uPCkVmoVqdhHdXbT2GfB3FV+9QjMORUV
         VEovwlYMZgBJ59+IumozBAqVIbZbCabPGVlcHtYkym3kbCfmK/qE0Y0mQPQS5qcSX3KG
         Ll7rdg+gJVFjxsZ23QOBWHPXH6Q/QqV7BkTvCRA/q3uD3EoyPpd8KGYlhY1/UM9LKr1T
         bR0fKnOBA5mDKGETj7aTRERH6SbawLQTCgePLoaK2WBSRh2rG6xw3un9n+oA/sYyMVI/
         trFg==
X-Forwarded-Encrypted: i=1; AL+hErGDSJALVjnLLjDS/wq3w0uR254/7sq322h0jyiJWsc2/B3KuArpGD2J+BQsj1Wwsh1Wh0ROakqhNM36Kag=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBP/Vo75RPPX9RXOjG17DZLYPq6+FRceincnLbm2DyS3FHJS1H
	U1OqUoQVf6ohfZ7Lo73niOnUcxkgK/60vHQZaHCCmOQJqZJSiKP2QlFy
X-Gm-Gg: AZFdTZfgkCJCyR/bwNAL8Fk4WvTlx6qpH3LtuJljtD83E3/T4jMbhNovQ28f/lBn3lY
	IIEb62v8+D5l++Lj8sUrmHzQFDYX2WWSR2F+QRb3PHPisRjIYecjyh+mXKaCF39gdqsNE3nTU6S
	z2p8IWLkDJrXGcQ4UHguWZEbLaVwmUglVq5DdfJMqdWirtR6g5VhDyi5U0jdEVtznU1yLCzbv7v
	JE742Xo72BOk7PDx2M7zSIgxc5HGRPd1OwbqwMebAWL6SMbuhgkDgVYNuyDD4Z3WG+G43eZuWEn
	tivmeO6IsdPSV3pfMCv2aP38Ppnbs64OluBxV9wSY1Jkdszc2x0ZxAsnkqyU4ZjQdTHoUP9+I5B
	Q79fvd4O5OnNu/7KW131jijqv7SY06pJYVmEm5LDtMv3FylP+Xba6yEUCPG5D3sioZq0SR8ZQS3
	q+a62mOviUNGCP8z2QoRvNDUviMXJtSV5NnUqRn+LAJyaSF4P/glx0OSzF0Q7VseCnmVRmDEUNV
	76YHJfsuDx+QjgMaPyrrJHaFGvOwwPeGEZFXekKWDrosuLSQWwoCh6PkSCDAAVCIQtXTiukDqps
	A6qC1+wwx+drgC2FejueILxi1eEQvX33e9W0Uqzyq+M4ADkVpvITf1b1ledEtKBQWSGwkEcAcdN
	m
X-Received: by 2002:a17:90b:3849:b0:3bb:9967:dda3 with SMTP id 98e67ed59e1d1-3bbbb7dc7f8mr1766925a91.47.1797935121778;
        Tue, 22 Dec 2026 02:25:21 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm6354912a91.0.2026.12.22.02.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:25:21 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: Marco Elver <elver@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Christophe Leroy <chleroy@kernel.org>,
	Venkat Rao Bagalkote <venkat88@linux.ibm.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linux-kernel@vger.kernel.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [RFC v2 11/15] pseries/papr_scm: Fix the bounds check in pdsm_cmd_desc()
Date: Tue, 22 Dec 2026 15:53:58 +0530
Message-Id: <c56601029bbc71fb2319ef44e6e1e77bbd0df651.1797933993.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797933993.git.ritesh.list@gmail.com>
References: <cover.1797933993.git.ritesh.list@gmail.com>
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

pdsm_cmd_desc() should return the descriptor of a PDSM command or
NULL if the command is out of range.

It does not do that today because the range check uses "||" and so
is always true:

	if (cmd >= 0 || cmd < ARRAY_SIZE(__pdsm_cmd_descriptors))
		return &__pdsm_cmd_descriptors[cmd];

The caller i.e. papr_scm_service_pdsm(), does not check for NULL either.
This can't go wrong today, as is_cmd_valid() rejects an out of range
command before papr_scm_service_pdsm() is called.

But let's still fix this by using "&&" and by checking for NULL in the caller.

Fixes: f517f7925b7b ("ndctl/papr_scm,uapi: Add support for PAPR nvdimm specific methods")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/platforms/pseries/papr_scm.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/platforms/pseries/papr_scm.c b/arch/powerpc/platforms/pseries/papr_scm.c
index e9895e9b070c..d008dba56708 100644
--- a/arch/powerpc/platforms/pseries/papr_scm.c
+++ b/arch/powerpc/platforms/pseries/papr_scm.c
@@ -931,7 +931,7 @@ static const struct pdsm_cmd_desc __pdsm_cmd_descriptors[] = {
 /* Given a valid pdsm cmd return its command descriptor else return NULL */
 static inline const struct pdsm_cmd_desc *pdsm_cmd_desc(enum papr_pdsm cmd)
 {
-	if (cmd >= 0 || cmd < ARRAY_SIZE(__pdsm_cmd_descriptors))
+	if (cmd >= 0 && cmd < ARRAY_SIZE(__pdsm_cmd_descriptors))
 		return &__pdsm_cmd_descriptors[cmd];

 	return NULL;
@@ -954,6 +954,11 @@ static int papr_scm_service_pdsm(struct papr_scm_priv *p,
 	pdsc = pdsm_cmd_desc(pdsm);

 	/* Validate pdsm descriptor */
+	if (!pdsc) {
+		dev_dbg(&p->pdev->dev, "PDSM[0x%x]: Invalid PDSM\n", pdsm);
+		return -EINVAL;
+	}
+
 	/* Ensure that reserved fields are 0 */
 	if (pdsm_pkg->reserved[0] || pdsm_pkg->reserved[1]) {
 		dev_dbg(&p->pdev->dev, "PDSM[0x%x]: Invalid reserved field\n",
--
2.39.5

