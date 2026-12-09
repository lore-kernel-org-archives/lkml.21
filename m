Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796791445;
	b=H2AcqBkeOF1xyJ9CSb2fC4+Z72hpWWqp7xhqkctp4QfQ4rl/FprDoVcH+Y6DvoWy0nwI
	 VSbtQbRZ5FeK5g2FWCdMvHwzYwvI39iK7Xw7IOcSxwqGnQ5IXctX1X6wg0aHeh7bsGDYJ
	 GIdlBBTm+TC8IbZXBvxOjijeoiamS4zmgHMPi/EowUBH3jeCwW9f10aJh26s7VpsItg76
	 SXSBLD+rAx6e87+NOL+rf1BvLO7rXUkRl92L0ijc4ir3V2Qz36lCjq6T2t6MNn3+qDESV
	 D8BTyNznHkpNgPfAq8Y8bwJj2MI1VcErxZKHxBPjO2gvZ79vQEd2BhGn89SyhyJuXZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Egr6gvMVg2TMFb+PDLoJEGFDIsJVN08RBHCRqeJJ8Ho=;
	b=suQIpiBEDWILOluYjNWtXuRTHnz+jMeFf1ibJ8oppN0zSfSJTjQwzY0fbFQ6xRDijnFu
	 mx7mJ+UpiMj0d11GClhXWOnOHM3IKLNItEny8NyHTNqrcSxt9xBCNrPqi6GBZ4vTWbYEU
	 YvnVdXaSStKfXdDPMl5NgF1lQrFR+n/UnJxuc/ZZxhfqyVXvzAoQ4G72qFgN6U/01SejK
	 BdcI91VeH4kZJCsoeOLEZFJx2NEiC22IAqLh6sGcN9GdM9bVBhowAH/PQmRWwx9qVJtFB
	 woC0Mb2CD73yfm+0k8Ue0+VMdPgo+jRWMHKOpfVKLPDuIcOMUHbXLegNuXnDKixdW8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yu2k56JG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0AF606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 04:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED0AF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yu2k56JG
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso5154545e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 20:44:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796791443; cv=none;
        d=google.com; s=arc-20260327;
        b=VigY2gF40xqvrlHUkQuuG+lePc94jTQ/kozTBYiUmjKds6ID7wWHxwuDW500czlVms
         PED/ebd45WN7QkpkGajSx28LeTMGthRaSM6OcvNNQXljow4LDsDKE+f4P21Sxd29dqe2
         j1tbbqcUpvxJXbyUdKTedpY+OzZRkLXNZpTJ/fdfLJDXwirGk3P4L7np67tKtp/fV7fE
         +TlhtJnn5odj9gzBGlblAhFuc9N6hF0/KdYX/zVcdYYjUrG9j9w7QZXXUD79XyYxoKlt
         2PRPvvQo3fvBaCX8IhHmgTR49JA8rLKVJlutxiw9uNanJ3459/TAAaQG7yOYHhZAlRY7
         7lQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Egr6gvMVg2TMFb+PDLoJEGFDIsJVN08RBHCRqeJJ8Ho=;
        fh=UPqXYs4dKxvwW+3Ow2kdO3nD0uQo5ngmIaK6nsdQFa8=;
        b=nW5zqm2xsmqXu7rAEZ2bzqDiA2T1v5BBpJynq8R3d3TCxS7HqUkokqBgSRFVRCSnnv
         g5J3MXbXxYrtbiBRzzulkrk20SEBZ5lJCJpkQZsFkPG/cNO+B8vUTielHhVZNz99yT1X
         XIOJn+IOLfQV2gJD66nbAdE3ZLVrTtzLeT4BRszZpdHDmJSbsB2xXV/GkcD6XySsp8AO
         Q7GA4dWS/DgkeLDMdICQ5qPO9NVcC5I9+jindJJplI/H9PPLfrP+HIf+uiZcEZZLuIVO
         x6vLAS4igf470sQS6sX3ZfyzS4rAgaEVP2KefSHmcXrz1COTQ1tTg5ikC3wW2O2o5oiu
         h3CA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791443; x=1797396243; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Egr6gvMVg2TMFb+PDLoJEGFDIsJVN08RBHCRqeJJ8Ho=;
        b=yu2k56JGhf14ILfYY8fnZpucNFBIpAJOV98W3rKUcMDxjyHHuygtiyfuuIzBvmlL9e
         hQiWtt/ZnW8Wv/vY02u4NRLcwsR+zHusfIvJOEvUIs5vsnYb+Bi1vc70OzYmgYzX86IB
         AHFqO94jKM5MoQ44YLuDj+gz36Mo7hGMuxLf0l4NQrC7AYBfiOOk4bcGI/qB3PFHl7aj
         U7a9Fq96kNKd7Iu9DMd6viHGSIz8h9kGW8alRCQMFSrwP9Vz9IOJVKSJxa+WoRbjgfxn
         mZPvX1yyvduayBPihezhVrgyvhd+0O9tqnBRxme7miRNqGwqvNjHzo0n4JfgDImcXklt
         cCHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791443; x=1797396243;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Egr6gvMVg2TMFb+PDLoJEGFDIsJVN08RBHCRqeJJ8Ho=;
        b=sGZqng3VRaRxxz4omCIq6GQzK1DtvVAYtwJF6JA3yLCBrt2pI/H8RK8V6x5SaHcYWP
         roAo6RegHhC5aelbnDt67gCoyGe6LYSEtEVt+QR6mfmeRxZDRmPstBCgfg3gFIKwIoRR
         tpvEs7p7NxlDiqqzxZJ9FdjPDgiEdPNVHjVHEml6EfC0E4WezSiiWQPIDM+uY31OAs4+
         5Q22VaDaCz+cMlOm15L7+RdJI1tHYSkCCHPvFWSG2PGZXYfdgmPLpS4hZYVjRAuVKM6p
         bs1zIv1q/7wGaHcH9+zlq4oWavhW2EM9DZ4GyFnIfeuNYJMngtBh+tibzPnWDcS0HNXO
         Sbfg==
X-Forwarded-Encrypted: i=1; AL+hErFXMmyp2I8HnvodjhTNLecgzNHV+hlEQOfkOr8WVq/34DTZqhGE5LyJhCl9ixKjtaMgmvceCfvkk0kFUzc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xCIsXUyYQTL9FGmOvyLKi09tj+gMn5atgvTGeQQ1Ad/UWlNBh
	czxlQHG90huY2PGF4w1SNdPdjjgjc6FoZ7G6KSoayKLdC9AYTTOUw8DziW+4EO632akM68BrAs9
	khDwcsCKDqy0GOUzTbMI6LVCjIsNiQ8Y=
X-Gm-Gg: AZFdTZecm40w8ZveEID1oaxKgUJZGgZDWlfrwOzz0otIHFMm1wjJqSBDu5sJAPo3GFo
	URqO8hgxTqJqzFebgPB9zR2HRMTUlnpUmnGxlelsG3O+boKuUxS+ZbJzPJEp480mvSVe6JRVoEI
	ClPpmnqsPBJljPy6X2JBKhSAExWUi1pdczgxGLyykJzizV1u0s79jMdD6sB8Eunj1sEpx6rRGC5
	fNvklvX9QUT93c8LKIQDLCaBpDDu8VFSQjK58VznrWpQxNSQuBRKty7UCzqC+2LPs5RJ7zXNzf7
	YU8nS4Vtf5A7XBFmND2EPKKkQqjsX+t18O6Px3uMHPdZ6q4+Ar6KiOuWV94xJd+HEUqRVSVaJTc
	V1qssZfkWaEm3K2HuogPkzYYBgHDgl36XV9XDsn59/r8SIGqSPODJ/w0XvsfRsYqpT4pGQh7+Fs
	1pjgiiqb6yWJYR98Y=
X-Received: by 2002:a05:600c:6744:b0:4bb:6118:4c9a with SMTP id
 5b1f17b1804b1-4bc0ed519eemr30445855e9.30.1796791443173; Tue, 08 Dec 2026
 20:44:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-smc-mr-v2-1-84586876eece@gmail.com> <axdfpWyD42Yokxxp@linux.alibaba.com>
In-Reply-To: <axdfpWyD42Yokxxp@linux.alibaba.com>
From: Wong Steve <shyckless@gmail.com>
Date: Wed, 9 Dec 2026 12:43:50 +0800
X-Gm-Features: Aa3M54rJ0HG_CG6zAYwr_lSPPLe76CF2_u3LpZSAl3rFWPDynfU-2znJaB_XUk4
Message-ID: <CA+X8SdhL3kjYtv0DBva8rhdp7qS5D-f4mVxg8n8BHHfgqoG==w@mail.gmail.com>
Subject: Re: [PATCH net v2] net/smc: deregister the MR when SG mapping fails
To: dust.li@linux.alibaba.com
Cc: alibuda@linux.alibaba.com, sidraya@linux.ibm.com, mjambigi@linux.ibm.com, 
	pabeni@redhat.com, linux-s390@vger.kernel.org, tonylu@linux.alibaba.com, 
	kuba@kernel.org, vulab@iscas.ac.cn, willemb@google.com, horms@kernel.org, 
	edumazet@kernel.org, netdev@vger.kernel.org, guwen@linux.alibaba.com, 
	linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026, Dust Li wrote:
  > I took another look at this. Since SMC requires full mapping rather
  > than partial mapping, I think smc_ib_map_mr_sg() should clean up /
  > unmap on partial success, similar to smc_ib_buf_map_sg() [1].

  Thanks for looking again. ib_map_mr_sg() has no unmap counterpart, so
  a partial MR mapping leaves nothing behind by itself. The resource that
  leaks is the MR from ib_alloc_mr() in smc_ib_get_memory_region().

  How about this for v3: smc_ib_map_mr_sg() checks for a full mapping
  itself and returns 0 or -EINVAL, like smc_ib_buf_map_sg() after
  Mahanta's patch, and smc_ib_get_memory_region() deregisters the MR it
  allocated when that fails. Would that work for you?

  Thanks,
  Suyuan

Dust Li <dust.li@linux.alibaba.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=888=E6=
=97=A5=E5=91=A8=E4=BA=8C 09:38=E5=86=99=E9=81=93=EF=BC=9A
>
> On 2026-12-07 15:35:27, Suyuan Wang via B4 Relay wrote:
> >From: Wentao Liang <vulab@iscas.ac.cn>
> >
> >When smc_ib_map_mr_sg() maps fewer entries than the SG table holds,
> >smc_ib_get_memory_region() returns -EINVAL with the memory region
> >still allocated and its pointer left in buf_slot->mr[link_idx].
> >The caller only undoes the DMA mapping and frees the SG table, and
> >because buf_desc->is_map_ib[] is set only after this function
> >succeeds, smcr_buf_unmap_link() later skips the buffer.  Both the
> >MR and the pd->usecnt reference taken by ib_alloc_mr() are lost.
> >
> >The stale pointer is also harmful: a retry takes the "already done"
> >shortcut and treats a memory region that was never mapped as valid.
> >
> >Deregister the memory region and clear the slot before returning.
> >
> >Found by code inspection. It has not been seen triggered.
> >
> >Fixes: 897e1c245773 ("net/smc: use separate memory regions for RMBs")
> >Cc: stable@vger.kernel.org
> >Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
> >Reviewed-by: Dust Li <dust.li@linux.alibaba.com>
> >Reviewed-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
> >Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> >---
> >v2 is Wentao's patch from November, resent with the review comments
> >addressed, since no new version came:
> >- Add the "net" tree to the subject prefix (Mahanta).
> >- Drop the malformed Assisted-by line (Dust, Mahanta).
> >- Say how the issue was found (netdev bot).
> >- Add the Reviewed-by tags given on v1.
> >
> >I found the same leak independently and checked the fix. Compile
> >tested on x86_64 (W=3D1, no new warnings).
> >
> >v1: https://lore.kernel.org/netdev/20261104022812.1484233-1-vulab@iscas.=
ac.cn/
> >---
> > net/smc/smc_ib.c | 5 ++++-
> > 1 file changed, 4 insertions(+), 1 deletion(-)
> >
> >diff --git a/net/smc/smc_ib.c b/net/smc/smc_ib.c
> >index daaa8a72da90..fa21d269196e 100644
> >--- a/net/smc/smc_ib.c
> >+++ b/net/smc/smc_ib.c
> >@@ -735,8 +735,11 @@ int smc_ib_get_memory_region(struct ib_pd *pd, int =
access_flags,
> >       }
> >
> >       if (smc_ib_map_mr_sg(buf_slot, link_idx) !=3D
> >-                           buf_slot->sgt[link_idx].orig_nents)
> >+                           buf_slot->sgt[link_idx].orig_nents) {
> >+              smc_ib_put_memory_region(buf_slot->mr[link_idx]);
> >+              buf_slot->mr[link_idx] =3D NULL;
>
> I took another look at this. Since SMC requires full mapping rather
> than partial mapping, I think smc_ib_map_mr_sg() should clean up /
> unmap on partial success, similar to smc_ib_buf_map_sg() [1].
>
> [1] https://lore.kernel.org/netdev/20261204055639.228261-1-mjambigi@linux=
.ibm.com
>
> Best regards,
> Dust
>
