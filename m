Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.240
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797276615;
	b=Hm2nV2Un28R/HzFNVYfzY7vYGpPT3KHRVts8mfDq1Yn0Xb7H3MyTbTUNbe9/tbKhZhuw
	 p0BQ2HGRu/YXUsdso9O/sAn1FhB6tWey8bkAYGAvzN5S2Eopmij6ip2tYr0RiTJu0qxpv
	 v+048VtfeEbvtI9OtmkENYVP0FPbEbQeQKlvzf7g/jYX92enERXRnsSp4J6u9iaV18tBs
	 KuZ8MhTbkbbM4R2b6Fl7YFJYXRN6I9iqbsk6iIhsRiKuwH/qwO4NztBCkmqxEPSiVCr4D
	 MLCQ3gNSkQ26ufb2JuJNKtdOZyIbGuzVN1Q+BQzO5C7kuW5ObBjAQjZA3E0o2SzKr3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276615;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Orig-IP:
	 X-Proofpoint-Spam-Details;
	bh=3wRY3owkNbmiFp+vqDnu6bPDnu7ftfg2EXc3sR5+RM0=;
	b=S5scpJUUUPz7c+tdafrbVcaPcrJevXlUWoNFyLMV7uh9z2EcDDjVuUVkHr5aDd3i7vSJ
	 jxQ/pos+19P13yd9TDU7By5iGzWHKu0LNtSVYJEZ98hzGfoiAwvg0CQ1Nj3Z/UYAo8A3k
	 NYAnvhT+0kpIQH5IYZI6d4DPXRdgVpsoRc4fwKz6H9KeOgVpW630U3qWzPDSDC6xLouYD
	 LFDC0cnAEQ5w6WoXmEb5ZVkswcSxqgQp0YcsdkX9wd+sIl7T59ZwvNilLv+C4Ju5FKatN
	 ILlzf5/Cebc9fZk0rQbJuPB5EtCgFgP/frsAsf+wb5rJrz6M7ZqCjb2Kld7U4EtFkUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nyu.edu;
	spf=pass smtp.mailfrom=nyu.edu;
	dkim=pass header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=20180315 header.b=jA14d2Nq;
	dkim=pass header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=nyu-googleapps1 header.b=bd4eXB4z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.240
Received: from mx0a-00256a01.pphosted.com (mx0a-00256a01.pphosted.com [148.163.150.240])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D745A606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:30:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D745A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nyu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nyu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=20180315 header.b=jA14d2Nq;
	dkim=pass (2048-bit key) header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=nyu-googleapps1 header.b=bd4eXB4z
Received: from pps.filterd (m0355795.ppops.net [127.0.0.1])
	by mx0b-00256a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEIG40V2472626
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:30:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nyu.edu; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=20180315; bh=3
	wRY3owkNbmiFp+vqDnu6bPDnu7ftfg2EXc3sR5+RM0=; b=jA14d2Nqt15+13tc4
	XOpfcE7BNufX3MYZiIg8dnBUaX85sb5npL/IudtypiybIXp/BqBJk/DeBo8KRe9z
	dhLLVcvL4IL2BSACVm9aZqHYKxP1dYAqgKFH1M3RTKtnkchj6cdgrMo3m/1B8SMM
	IUZ6EE67uiA+FmFLFjeUURzHXAkM9kPqfYtc/X4XazHNASp1M1rgKmDctrc2FmJv
	XTNRFhjz0e1IvKst1R219wVsb5P4n1d/iCR+o3PFY4mc8pJAb0gm+mchMejj85m0
	4eFJ4ZKfjas2Cstc344q3K0GgLFlXZoaG3Ie3IMLuZkfkNkLXstlQl2HLk+rx97u
	X01xA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0b-00256a01.pphosted.com (PPS) with ESMTPS id 4jjjycvy9p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:30:07 -0500 (EST)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a65fca25so5335941eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:30:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797276607; cv=none;
        d=google.com; s=arc-20260327;
        b=hb6cQe8MZKsr85hak3FuQgYsd5AqKZCoSjWJG7MqqnD0KHQmrzyQdsJ0FhjG8DBjDh
         ZjjNum0uWd5+4w30yKeyKeh1zC/WQZzT7UcMvuBCJapqDBCfQ6/oStg02DIqraOj7B7j
         QhHF98eWrN0GvbqhN75f5XanqoLZgZdt3ucR98TgVkBTRy/nWekwvxyWQdJdEGD7PFHN
         NizmOvteFnJcIL/4ZS/uuTRUvgZZwhrA8dryvTWiKZxJMTp3ZjiN6MxCLmVFe+DBY8pC
         FE6k2gB38FqW2qSNySb6O5JB1vumEZCwYdOlSJcZ/2+X8gv3LzQv48AypN4yLlByFDMH
         eSuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3wRY3owkNbmiFp+vqDnu6bPDnu7ftfg2EXc3sR5+RM0=;
        fh=u++XrimdXZfkcRo+THDQPExYOwhNr+20b1IKj6iRrOw=;
        b=lK5dlVcTVXVSJuxE5mIQ576YxLFxi0Q7TvpUwABsdIOKWCaX0E+fOJ6jqkFNQmjpEL
         UU213pziTNsQFpX617QY9YHOAICcL+WYqem5W+o5t1LB9L+YCUhkmE6UUTOeZr2B0DyZ
         8enBZdCDHzIsGSVBMVvm9saGCrYznYeqQUT6C7WWV48sNP5ALEhdhk7IF9sezCDePT+n
         TbKhKjD8rv1e5tl3WxkzXR3nm5PupK4kunmUTfRk7ZlQc21gddT6Gg92CbIRv/MTnrbc
         jwlmCW7FKEnnjjd3/XfvrbwjXxudA1p2otISMPsVVyDLAe0tdXBEqtJrO2zyvFK9YJkj
         ChKQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nyu.edu; s=nyu-googleapps1; t=1797276607; x=1797881407; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3wRY3owkNbmiFp+vqDnu6bPDnu7ftfg2EXc3sR5+RM0=;
        b=bd4eXB4zmDNDOIPGj3oCCNuCyiddvgDbuqvSoVEyYT/o2hGVDIiMKRwzd9PFNBwgN/
         Fqx5OevsFPcMSYF9iByaNfdsirf8EuBNQo1xRx0saY0H9OKTMTIuYlG9UNEVXiiP35Xm
         oAzkxzbzhjFPMJ9Jsx82TlK/rfPL9z3JHLsCPBC4fg5OWIxw3BRBNrvGBlLnEG0DCR4t
         ub484zMGi37J3UnRRP/FKB7pS3pSDZ4zK4woE7quJ7MdL01I65x04/rj3+ApkX7rjyAl
         necDzprsnu3ovwPCa5jS5CYr/qg2vrKuyEqrpZRxRlQC2RXd7LZN2Ly8EFGSvdJBDGjF
         YHwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276607; x=1797881407;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3wRY3owkNbmiFp+vqDnu6bPDnu7ftfg2EXc3sR5+RM0=;
        b=s3pAt2CG4LYMnpSMIRPupLrUbzx8cnBFi9XopU2t7N8BEN0koE3G0dmLPzNhMya7MR
         Inebc9tWNjGF5/hFJHKKz/AYHT9xNGyYUzmGqvqdyv+oSlc91Egiu5Hur/Q+ANvk35Xz
         /SS0FpxGRYXErambQdNIzq7bRBUm+hDY4wODcraoP7s2mWGaMNO+pLEu9AFljjmCpMD9
         tUc0GBF3tfdYRnsPGMVaGrgSHdsCbMLEF3yziW1pFkglwd/s2R9HZ4D/hO1XHC8nPULr
         Bx8qfqqNVeXVlC5IU+FYhFaY4B4Uunm40BiBfh6tMlqSRiVi1P3tiPPqVYw9Pi6GPVDZ
         LK0g==
X-Forwarded-Encrypted: i=1; AL+hErGanirGHRDiy/Ez40cDw2Vcqgw90J8iShUjlJPptgCUjNSBqujqo1+Uws4DImsqD1mWvRGnI4sXdHqLpgo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/N+v7u3du0ms2sPqqC5HHPaPk7BTiE+TQS7OZ+l38LXRtveKUP
	8EP3e0GhcbOQ7bOtbFO6Dy1kHskaXDWbU4Pci/EztVE2T+epx+rwiiyHeE5a5pWrtSi413eAmcd
	Bp245kiYRKx8UfHGqG0PI8iOMNmkkKNxw7nUwYn3MjsZdguSuFL0ugeqxRsazvYjhBjkgOnNoNn
	quJQ99/A+XNX0rR0B3kDkV2Zyp0e2kZgsiOj7OnA==
X-Gm-Gg: AZFdTZf//UGEx3+9pCGhtdxIDFfEcgOW/MO5ZCyt8cA6Ve0pIjKI4wSQfeHAuDihO18
	EWClf7vbi/Wel2InCjrKUn03OhSdRKgmf8pkZ5NHfUGkxOAK1ANFNwFxzl8Q29lLBjRWAdv8bur
	v2fLXSAPHE8wy/xk4UJORreHGsu2LaQJsWvH54RGPi69fIU9nxQ8QxPbaRkg==
X-Received: by 2002:a05:7300:1485:b0:381:6b5:56e6 with SMTP id 5a478bee46e88-389fc93a7admr7296630eec.16.1797276606442;
        Mon, 14 Dec 2026 11:30:06 -0800 (PST)
X-Received: by 2002:a05:7300:1485:b0:381:6b5:56e6 with SMTP id
 5a478bee46e88-389fc93a7admr7296589eec.16.1797276605676; Mon, 14 Dec 2026
 11:30:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118003641.1069010-2-kj2864@nyu.edu>
In-Reply-To: <20261118003641.1069010-2-kj2864@nyu.edu>
From: Jerry Jiang <kj2864@nyu.edu>
Date: Mon, 14 Dec 2026 14:29:54 -0500
X-Gm-Features: Aa3M54pW38lI35cca0MoPPnCOziJYty6yVqBjdqwl5I8t2UObkH0JhIfkTS3KRk
Message-ID: <CAPqbLS2h2QT=z4QXCGOTeP5BWtrCShWaLGf1UvU=cRg+fRrMdg@mail.gmail.com>
Subject: Re: [PATCH v1] libceph: replace undersized receive middle buffers
To: idryomov@gmail.com, amarkuze@redhat.com, slava@dubeyko.com,
        Xiubo Li <xiubo.li@clyso.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
        co+a9f1a2fc804a2921@bugs.sh, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3NyBTYWx0ZWRfX2zglIqpUtWjd
 uXDFDWlNCrm7Hu1FmqYK32Puq7P+Wtsa8HLLQsUajuOKrum1alrWyy0f/M04b+cb/TpOXXX/10m
 G/SZ76K1ntuMsyn2O01kYxQNc7Mc0YQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3NyBTYWx0ZWRfXzV/Jwmlu9kkz
 yguDNmb4WoxiZHnG65V4+KTWhEnKmijr2OWb03uNfsQ06xxUbVuYg+giQAy9T5qVcEOLlbsqNEt
 IwiMbKJ4VrXLXbU+nsJIKBUW/debn7mQOkASRjiv8xzPmO31mUEmiIe1fCk0QMM2q2f736ZpAmM
 JpZrJi2ncAwN8j/2i9EymD5ooE0ZRRUJKX9XIZHduRFOexvP1Y88GfxOodE3E/0iGq3DQI65fyU
 QIoFbtC0DuwkWd2bASKi7N9rhzM7Hq7s7+bfMrB2kgdBTqHbgMtQCxgr2HhoHLzvsTJNwZn57VA
 CRvr36DQBGDgVI+vVaHOx5idndLukoRIdFumoXoE/PgGh8thVVasqt1OHTSBeipVh5LBmF63eqW
 8GxNboVeilYU/KoO+B7LWsYz1uecKQJBR/FLrMjnW0dhoWKuwgyNBAyxdjEnnN2tuYl9l8l+MOM
 BlBZiFn7Mb9Xr0fK/6g==
X-Proofpoint-ORIG-GUID: QQJgvWZICFTXCOTLLhn5m7neffcW-RI4
X-Authority-Analysis: v=2.4 cv=NZhzRGD4 c=1 sm=1 tr=0 ts=6b2043bf cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=S0S_EcBMpFAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Se5WoFf3ZZRiLcel0nel:22 a=Lu3rmdZLeA08KL8VqJdF:22 a=VwQbUJbxAAAA:8
 a=4CFy9H_cbnzWbeAVNBQA:9 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: QQJgvWZICFTXCOTLLhn5m7neffcW-RI4
X-Orig-IP: 74.125.82.198
X-Proofpoint-Spam-Details: rule=outbound_bp_notspam policy=outbound_bp score=0
 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140077

Hi libceph maintainers,

I wanted to ask if anyone has taken a look at the issue? Please let me
know if any issues arise from my patch and what I need to fix.
I also want to apologize to Xiubo, I accidentally left you off in the
email, my apologies.

Sincerely
Ka Ho


On Tue, Nov 17, 2026 at 7:37=E2=80=AFPM Kaho Jiang <kj2864@nyu.edu> wrote:
>
> ceph_con_in_msg_alloc() can reuse a message whose middle buffer is too
> small for the incoming middle length. The receive path copies that
> many bytes into the buffer, causing a slab out-of-bounds write.
>
> BUG: KASAN: slab-out-of-bounds in _copy_to_iter (lib/iov_iter.c:77 ./incl=
ude/linux/iov_iter.h:86 ./include/linux/iov_iter.h:308 ./include/linux/iov_=
iter.h:332 lib/iov_iter.c:197)
> Write of size 4096 at addr ffff888023765000 by task kworker/1:3/4983
> CPU: 1 UID: 0 PID: 4983 Comm: kworker/1:3 Not tainted 7.4.0-rc3-g666539ee=
cdf4 #1 PREEMPT(full)
> Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 199=
6), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> Workqueue: ceph-msgr ceph_con_workfn
> Call Trace:
>  <TASK>
>  dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
>  print_report (mm/kasan/report.c:378 mm/kasan/report.c:482)
>  kasan_check_range (mm/kasan/generic.c:186 mm/kasan/generic.c:200)
>  __asan_memcpy (mm/kasan/shadow.c:106 (discriminator 1))
>  _copy_to_iter (lib/iov_iter.c:77 ./include/linux/iov_iter.h:86 ./include=
/linux/iov_iter.h:308 ./include/linux/iov_iter.h:332 lib/iov_iter.c:197)
>  simple_copy_to_iter (./include/linux/uio.h:228 net/core/datagram.c:521)
>  __skb_datagram_iter (net/core/datagram.c:435 (discriminator 1))
>  skb_copy_datagram_iter (net/core/datagram.c:535)
>  tcp_recvmsg_locked (./include/linux/skbuff.h:4268 net/ipv4/tcp.c:2851)
>  tcp_recvmsg (net/ipv4/tcp.c:2955)
>  inet_recvmsg (net/ipv4/af_inet.c:894 (discriminator 1))
>  sock_recvmsg (net/socket.c:1154 (discriminator 1) net/socket.c:1176 (dis=
criminator 1))
>  ceph_tcp_recvmsg (net/ceph/messenger_v1.c:34)
>  read_partial_message_chunk (net/ceph/messenger_v1.c:975 net/ceph/messeng=
er_v1.c:964)
>  ceph_con_v1_try_read (net/ceph/messenger_v1.c:992 net/ceph/messenger_v1.=
c:1245 net/ceph/messenger_v1.c:1417)
>  ceph_con_workfn (net/ceph/messenger.c:1576)
>  process_one_work (kernel/workqueue.c:3495)
>  worker_thread (kernel/workqueue.c:3578 kernel/workqueue.c:3659)
>  kthread (kernel/kthread.c:436)
>  ret_from_fork (arch/x86/kernel/process.c:158)
>  ret_from_fork_asm (arch/x86/entry/entry_64.S:245)
>  </TASK>
> Kernel Offset: disabled
>
> Release the existing buffer if its capacity is smaller than the
> incoming middle length, then allocate a new buffer through the
> existing allocation path.
>
> Fixes: bb257664f748 ("ceph: simplify ceph_msg_new")
> Cc: stable@vger.kernel.org
> Reported-by: co+a9f1a2fc804a2921@bugs.sh
> Assisted-by: LLM
> Signed-off-by: Kaho Jiang <kj2864@nyu.edu>
> ---
>  net/ceph/messenger.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/net/ceph/messenger.c b/net/ceph/messenger.c
> index 212e7797f9e4..ccb650708663 100644
> --- a/net/ceph/messenger.c
> +++ b/net/ceph/messenger.c
> @@ -2098,6 +2098,10 @@ int ceph_con_in_msg_alloc(struct ceph_connection *=
con,
>         }
>         memcpy(&con->in_msg->hdr, hdr, sizeof(*hdr));
>
> +       if (con->in_msg->middle && middle_len > con->in_msg->middle->allo=
c_len) {
> +               ceph_buffer_put(con->in_msg->middle);
> +               con->in_msg->middle =3D NULL;
> +       }
>         if (middle_len && !con->in_msg->middle) {
>                 ret =3D ceph_alloc_middle(con, con->in_msg);
>                 if (ret < 0) {
> --
> 2.43.0
>
