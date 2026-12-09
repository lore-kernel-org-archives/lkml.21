Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796776032;
	b=qHfobOyjhNb7zTLm62H9TGOEb0jsb2641d38anqmgS0AP7CsIZq2+nZl/R4+kimpEmDq
	 5My73offvXyzGSStCbgw31mwwMPm1Rv1kXcRq/ws5KXeTXJc4NNVwMkeiAos2pyjAJ6RY
	 qqUHzENXOqxBDYQz770sYFygvx10KNgJkLoyr9j4fQ/0l4pGkkh18r7u0pONTaQY4d3mO
	 UFcLvcMiRfb2nvFqWlo8LCXY9xBxwVBnzhiKwOzmUwekEJkFAIj3Jkqttfx/CzL2VstKf
	 E2zC8971QSle9ZXrZ33HKWRDwj07D6EC3JiesD9MY654BytkViw/LhrgeGrwrvvLuaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796776032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=D2pjO1+hYudpSlHv82HHaXhPEXWyB76asLFn0xobm8U=;
	b=ZDnxbP5kbO/qPC4h2KeRZh57uGdEOMXjEDy58gzsGDlmLpzCK7tDaAo0XhA8ExzoJ+iu
	 Mt28t2Te57NSfmcx/qEv+BWtENDN2cPvaubdSGxY+pA3JGV5hjjkoIwPDdP3foXxJCziP
	 6ilZ3hTTTYWdc87bunC/iMtxj79S7dSDdcD9WrSwEXffx7fvKJB6ZmkZUQJZrmcpjNu+w
	 DKUXbM2bOutW8LVis07qTf6nl7nw0R0RCvWOtusi1S/tXExBTj55VTyoYx5L6QYLPEcFj
	 rfNgL41kJwBtDCXlbD8vfwauhhPMhTVIawIbZKb3IrkNbp9yiTO/dHAMFG89Lcp5ZWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=nfmpdkjQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D10B606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 00:27:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D10B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=nfmpdkjQ
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so523206a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 16:27:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796776030; cv=none;
        d=google.com; s=arc-20260327;
        b=dremnx8eq39LrnUI4z4cNYBOhC5tVZ0lzphgBx2xWYbjk6Rsjz91497QTHDLyBRy21
         BFwTJrf5WhM+gX1jVAKgS/QQp39IR0wBLZ+uBGjB4z2FVyZafXaM4P/QdM8HTG1MKFUa
         03ennkcQHTV5V3j0eB6Cfjd8FsDYgP6MDioJjNn9t4uausjFOOPPv/HfXugpVLKEkdME
         KJv9eQMUJiWO9rGIgMYbkpUEp1vWN5TgIFMBTS6u4+JvcsWNaG3wPrx8ltsQa9/TeYDS
         T31ruKfext8OMK4CfBbcsnjBPlmaId6AcTn8t8JjbSTgpp36RW5ELdggqkiGR0oaLEvp
         Rp0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=D2pjO1+hYudpSlHv82HHaXhPEXWyB76asLFn0xobm8U=;
        fh=0TaGXF3cCOSLjC2TImgnIJZuRDGSsgTCBFE7C9VJZVo=;
        b=fAZcT6gvr5E9NhLCRyA5DWk0K3vnljlhuyJAGL81+pwL0xE4ZcwrRnBJWiQD2K4KoM
         7KQ56K/YzPvmAE4iw/Yyglbb+LC8hVs+3uxOisdQd80lY0p9l33D6U6ZQQtTw5wk3mk5
         pO0u120DKTObsc+3BOCQVW+W0yA+COUoOuDZlvyjpuRxcMJX3S2ix4cKkthMyfBmFtwH
         kZYdGt8vUvQ81am8pbi+qJDygYeCIolX3JdVR60uxe8MGbJCCOBnKc+Q+BTcu+pJmxQ0
         OOuETk7IC8wNL0XE6CdLx8Rubm4A/VMBa9LRa/JXkrTkvMEbAw34m6QCWbbjsc/1FNHA
         hrNA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796776030; x=1797380830; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D2pjO1+hYudpSlHv82HHaXhPEXWyB76asLFn0xobm8U=;
        b=nfmpdkjQyVrdk/F0gruSuTv5wJuTldIoM0iuE4spdVrdk3BRsfsE2sZHjjZGRm/L/z
         9oRbVKDcaDlLqxkVwle4qDPl9GnhpsrZQIF6b2MYXSMB97alxXA8pCrqIEJq0r2BuXOY
         Nc+eOSNLxkm5jgfPGs9t+uCdWkr1M/IE/Olh3NE+GYkB403IVwfIMwq8WCte92qJzdDS
         QOvq8MIwtZiOD4oquNFmhRRZj5RNAO4mq3T3O6o9uqIUHm/qseSXIN1M6Qbfjw0yjxrR
         lrzLVoepmtgBP/lNlzryg7e9qJjbPO4LCWPrK5XGMpEiJe3IiHQAGOgMpaRPYZXZIB5B
         WhZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796776030; x=1797380830;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=D2pjO1+hYudpSlHv82HHaXhPEXWyB76asLFn0xobm8U=;
        b=jw9XsCWbOTUfmVhXV4W9F8adlJuk8H9+ELaBoFp+YFYIy924eyfXwQFYWTxmFxOW+4
         lajzFsXFPgdc45Ot8dd92yqIWR8TA6IJUwNutla7aJKRb9/d4X+UtfpJHpLbORXWopSy
         uzohxyCa8AWEOxIhUsfz+V0VlQ/p7E0XoEXLKep/MMEMTbkEpbkXEcSpYVe662Hi+uOu
         OrV46r3E15qEnbN6fD/LjuBC9qVQNcOkfE4sCzDOdVkHR//+bRVKnQJ9HPe8m9l1gvKV
         16f+pkuMBD5dOYIVram5+xRvh7zOrKH3TN5gJ07tCOJDRaioyJk0NTgaKlgpp3tMeQN8
         Rd3A==
X-Forwarded-Encrypted: i=1; AL+hErGCECt7/J6vSW+fxrj4D066LAcj4dWUBp6nDNIIuYtdlP5NN4pegmLk3F+Yi9XbBS3sYxjx8ot/La0C2XE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGO/Wfp1bqYqLIL269bHVc4VI68QU5hk3k2OUf0t8KKcDU5/2Em
	Y3etwEnYSiIepKK54DErUNk0LWb4ez7psYR0TrmWaAxJL278W1m9itt1RWPqu9eDFZh8k5dmx97
	sFXJi/3k/OD4VDv9YdDeDTaxdtBRUPDX/mn6PrySiDw==
X-Gm-Gg: AZFdTZcNBCsBdohDIRNZ0bXWnMFLKZHkoe3MLFmKrd679/esJYPJVRpis+Wz9BUayru
	dcZ49/b6SsDbsNCSREnhH0IImfJcaOdQQ52HidGoZG3c3whaAxNA6M4S9IRtoKPah3C+4QRRrpH
	lMzVkM4s6rBdwhug6u2vMv2cHL8G2mo0OkO0VMxfHyEnyUF3RhmbqEOB0Hgquzv22M++Zh0pg4E
	JMjr6FHgspQGpmGaOx22Cm7sU4ESXYHv4L9cE57DX2/prhUG15Py47Aqn3RjfTElqHezuXAjJCP
	1Hu0Kl7ISV71J02gdgf9jtsbyvhMx4VSt1A0I0HR8lt4IadL0Am/N5NfZ63WDOvistuIIS31jKr
	jalF7omQDEu3mSZ/AgKZm0psvpxjHSAEOLk5BRm4Wz/zv4tyxFWAMNLz2GXb4Ll/LtBENstcWYF
	kqmVqcBSg/a17VBm6+yPpEhNhoX2o=
X-Received: by 2002:a05:6402:5d3:b0:6bd:3bfd:abcd with SMTP id
 4fb4d7f45d1cf-6be65df1597mr504482a12.21.1796776030672; Tue, 08 Dec 2026
 16:27:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com> <20261207-b4-libceph-revoke-fixes-v1-4-9afe8acaf610@uk.ibm.com>
In-Reply-To: <20261207-b4-libceph-revoke-fixes-v1-4-9afe8acaf610@uk.ibm.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Wed, 9 Dec 2026 01:26:58 +0100
X-Gm-Features: Aa3M54qHym3biE2t3URmKcysADmvKzPhgx1jhwRTaMb5ODRYAJH_JL-E3_G7DpY
Message-ID: <CAOJNxRLYTM=JwjuGHJH-Ofove69hVgw7RUQU8+o=ytoWxes7ig@mail.gmail.com>
Subject: Re: [PATCH 4/8] libceph: skip only the rest of a revoked message on msgr1
To: aainscow@uk.ibm.com
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Jeff Layton <jlayton@kernel.org>, 
	Milind Changire <mchangir@redhat.com>, Chris J Arges <carges@cloudflare.com>, 
	Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 12/7/26 23:59, Alex Ainscow wrote:
> ceph_con_v1_revoke_incoming() skips what it takes to be left of the
> message: in_base_pos less the lengths of the header, front, middle,
> data and footer.  But in_base_pos counts the header and the footer only;
> the front and the middle are counted in their kvecs, the data in its
> cursor.

Reproduced.  With slow replies on ms_mode=legacy, base + patches 3, 5
and 6 (this one missing) logged 190 and 198 "try_read bad tag 0" /
"protocol error, garbage tag" per 2 minute run (and ~240 with base +
patches 5 and 6).  With the whole series: none in 4755 (1-byte writes)
and 4566 (64-byte writes) reads.

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo
