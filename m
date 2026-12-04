Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796428643;
	b=eSSKxukJ43llF9nFbaNlxfJob6c11SKY1/VdOPIO6cYOXMZeArkkn1h02xhfkNWbQiLY
	 gkIpE1Uocq3nd3ayLU2iInInM29GvAfGvkXPx3f/vXfoI9wzL7/7P/bqzFDqJ/NIXgoS3
	 5Uo9ilZN1skiUAkj1IJaiw3NcdT1CRPNt3iGGGrk6bB1l922aL/daQ3FGuROXcUe7p3E7
	 iHldLYhsALKB/RNLtgeSBd5BOEN4kogK/B/awQWhKTsj6NiJXzE2C79KFJfgWEZlcqiOy
	 pQS/bIQXKZRmOLTx4vMLdbJT39IN2Yfob3Ilm0XNc1X7FJbGzjBuv94aZBr3H20THHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428643;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=gALkrtJFxzGQb3jvUK3UsoQPEOUBpstnys9Z7w+roSo=;
	b=FH7/tnJDc5oMruOsiot1EgGVChnf7al9/zHDCrsZ+Mv+ji1esSXa0PG0Kl8rKZY0Bbcf
	 E5xd5WTysCYij+LkVf+d9mVjCEOypGOR3wCgn6vGL023n2bPoC1z6FieMrLu0rpJ5g5dP
	 +VAZHgMjvrZvRvJgjpyxzLF/RLI1QjCr2IKbP64Qm9B8q4ottX1T5gPh+h71Q5xHkmUzL
	 fP1UyEpz5Rsj3upRw6WGZqgsBlYNbrNQo1Af8vYzBb7j09LQNrjPDPMaZOjbueOJwIp5h
	 qD3XkEQhCSRl324lZ12dmZJgs8WaNC04MNGWPw2F8hlGhMcEt16QysV8agjbJLypYVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="O9P6Us/A";
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C00F606A336
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 23:57:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C00F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=O9P6Us/A
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B4NW9xF2830331
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 15:57:22 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=gALkrtJFxzG
	Qb3jvUK3UsoQPEOUBpstnys9Z7w+roSo=; b=O9P6Us/ANz997HIi7KY4fGT9sAK
	sZnwYBU7bA/+84fnQ1UkHgg96Nc24p+ojFhnQi+7WGYS1fqhXefDDvy6jOmQ35QO
	UkuciEaiQRvbm8B4QoNMDyMEUun7DsqfQJox+DxWpwzmuCs8H2A+Xzecp6y2vLKZ
	oNIXsrg/MbgcDgrA+tA0iiXru+5Of/mHX6fn9Z9tAaFloXTN5l8eNTJ0/ZIIEJjz
	qbCJY+ouRRezJyUU6ttdIR+35TFH1r7f3z5ZSp0SH0JXwc6fCxwuWkkovqFBiMvk
	45bxEXEexrGNA8maoYRLmFKqUDDPucfWWF1vArOnMLXeYf+2CEIupXY8/fg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by m0001303.ppops.net (PPS) with ESMTPS id 4jc7998408-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 15:57:22 -0800 (PST)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f05b674e3eso14741675ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 15:57:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796428641; cv=none;
        d=google.com; s=arc-20260327;
        b=s6RBJ9saaV1w21fV/VWwZBWRQPzSl8wFCimwaEy8JHItJ+lO4wnF/leFRe51DjSBkg
         gaaya1IyGMKkHozhfA0t3O9UzKZ9TMstAKKtKVZSQ/ipD93aIFKuoHOmwZtjQO1qrNvT
         GaPuZTdN8wAGWHqVx0T0bboxCuzVZq1djB1z4n1+SYnOlMR1520xD1OAe4JASSu3O2Id
         d8gr28HMTe6uHuex01Up5r+sDbFzXmCyZx3Vh+VertqhLj8TIXGK6YEkzr+UXKn50DbZ
         2DJwCbuqVydIiX6dSh0Tg4cBxlM98lfubyeRMwnc/6WSoHSbh/lWEFc/Z8+jvyTBfKKl
         za8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=gALkrtJFxzGQb3jvUK3UsoQPEOUBpstnys9Z7w+roSo=;
        fh=3Gm9QSw5ffbSTkieLK4Ph7Ac+52Qcjc0dXvxXXwmOiU=;
        b=nRpVYoL4kgBU55ieUfcumWcnuL1sYtXPAk9V0iyPOP5w5o7V6PdIfBFfdiLaVQcfjI
         0z4jJTD3A2oRS2DQYBWfd3a4owsWti9+8xCq96L8YWL/BmPqQ1EV7PeStT0gbIHinq64
         YDt5VALaqmrYLM3O3XbjBP9hWRho6nnTS3x8UYbO5FRoRwwA3yVlXKiSov/+VygOTBDQ
         NNLPzZ5Fjx2z2R1h+J0Ro6UGYEzLsRAInxs1Nt2Uik+S7bMWTPE/uPJJuF3F4AFiDvZr
         ltcL9p8A3CdTZg8/QFlFoShcSCjpRy9hTvclr32w4HKwyquQVMdXLsUiMzP7LoCDYXNj
         OKSQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796428641; x=1797033441;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gALkrtJFxzGQb3jvUK3UsoQPEOUBpstnys9Z7w+roSo=;
        b=pNc1YeKriiDx97UmnIK6n988yC27Ev85ZIRbAioUcb2RdaoUXuljrGDAC0RS114Ay9
         AohXO9p6KLzJccVnj1dsGaA8z4XhfdFVJSIe+vWbYAdbmyEMEZ+VZbzzP9O0Ci1/lgBb
         0mLeWzXLkQuUV8jQc6Ii8v4U16vtR8EhDnRVqWUSZ6d5BtajPkE640ROjO5OxFoHXyQp
         pqU9ka1WZ26onNviZ67YlMn3g49NXY/WOaiyCJhI+5mwD62JFovXjpRkP6do3BjazTDM
         cKP/Sp66kydYqh0dwhVBsogvQYacTis6/ReN6nLTSjYf5330novDnMW0VDGoqpx0JvhW
         BYRA==
X-Forwarded-Encrypted: i=1; AL+hErFKEjo9hJ6uYeYJIPPzndo8vK2oCmRiVMnJjIv0ldJNjshR73p9upcgTNFnEf9z2Mk9hvDs7h0kGmLWdLM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUdNbygwtWxSfCHyT6kSVaOuOyE0qc5a0jG0s35+CiXTChvYVd
	GddljowtkDmwTG8GMgVtBNYJfPktGVS6krygpCZuEIEuLwesLmbSk2qr0s/QpVcXJqNnXatFbzf
	yGQKuGbu8oBATqiUWUpOUVVd80BvtX0GlpvsI5LrVaOXRbIAn60Rr25enJmmg2XW+8WXo3b+XYo
	ZUALYvajv8B7GpCKXy4CXWBAJtpmTM+eTiymakSeQ=
X-Gm-Gg: AZFdTZcw5UIFF9gBnWM7tz7ZfJlbRMULvI7M3NmBk6tDacl1gtMZUw6TpiVpa94+itH
	HSra24I242DL9ZXj9ki4EUIAiMwfKYS85XS/x7c/zKGbzggz3B5dPY236UAYHS0FYf9KvoKIfHm
	7SNc6nNaeGUdr38pZz44vvhnsdWipJs02MMLcNRgauEMRoGNKMh2CbsP2t47fLXLLDteseqLIrM
	zaTgT5c2nBK5baBOZTpjM4A0G+zDnpXaR6WPTAcoOIAS3CYorg=
X-Received: by 2002:a17:902:d4c4:b0:2f1:3886:3926 with SMTP id d9443c01a7336-2f1ba15d5f2mr32966665ad.29.1796428641213;
        Fri, 04 Dec 2026 15:57:21 -0800 (PST)
X-Received: by 2002:a17:902:d4c4:b0:2f1:3886:3926 with SMTP id
 d9443c01a7336-2f1ba15d5f2mr32966205ad.29.1796428640708; Fri, 04 Dec 2026
 15:57:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-7-toddfreed@meta.com> <179591022206.3135.561641643662591036@kernel.org>
In-Reply-To: <179591022206.3135.561641643662591036@kernel.org>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Fri, 4 Dec 2026 15:57:09 -0800
X-Gm-Features: Aa3M54qiVYTZikpMJoJKvkNPBb3H0gcT6x2kmBeK4tmqizstnLtmIQTABq1gxtU
Message-ID: <CADh2yMwV1JVRH9iHsVf5_QZeU48BP9D5H4PbHfArm9vwDHcOWw@mail.gmail.com>
Subject: Re: [PATCH net-next v3 06/12] net/sched: add act_psp for psp
 transport mode
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, andrew+netdev@lunn.ch,
        bjorn@kernel.org, borisp@nvidia.com, cratiu@nvidia.com,
        daniel.zahka@gmail.com, donald.hunter@gmail.com, dtatulea@nvidia.com,
        edumazet@kernel.org, kuba@kernel.org, jhs@mojatatu.com,
        jiri@resnulli.us, leon@kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-rdma@vger.kernel.org, mbloch@nvidia.com, pabeni@redhat.com,
        pctammela@mojatatu.com, saeedm@nvidia.com, horms@kernel.org,
        tariqt@nvidia.com, weiwan@google.com, willemdebruijn.kernel@gmail.com,
        kuniyu@google.com, bpf@vger.kernel.org, ast@fiberby.net,
        qingfang.deng@linux.dev, toke@redhat.com, shuah@kernel.org,
        corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
        matttbe@kernel.org, dsahern@kernel.org, j.koeppeler@tu-berlin.de,
        hangbin.liu@linux.dev
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA5NSBTYWx0ZWRfX3jbzcxAUQA6x
 aBS3l7kt0jQKtsyguKFMcHxRgPP+5nfjWXIiW8DheYMzDdrSH1/XPZrxmCwKLpF7YitwRy7NK6i
 n3vfgBJUDXwTHwMHZe3fgCjOZIkM760ekTJskxrfS8h/UjEQSqELHMiCRoe7U/CzwY5jO74iZno
 /uP8yETIrWQthVRxAgyuQC6NtWA1Tr0WfeJuspBbRWeMYoLXl3wBEgIuqQsRiBPnMTVEeXrjfYt
 Vo1Xjt9klNeSWD4a1UnOJG3gfes+Ll7/YFbL4RPcBeAaCvntmHhSUn476ORSfMDpsrs/nTZcIsH
 Qh+q1drKa+3T1vPRvENgrdAIbiiPltSFgoTtUrFZzr93LX5XEgBkoGrjZDvFpzRmSktdLwDdhbS
 FtXKDcCsjDhripbpBvT5/OsHT8vY9Zudi8NCeuP5bASBAYGoEN96Sy0Tp9RRCaBv5Crb8QBHsL6
 7Q2DnePLMeByiJRFJaQ==
X-Authority-Analysis: v=2.4 cv=FLeOVOos c=1 sm=1 tr=0 ts=6b135362 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_78whYxrdx1mplLwxq1U:22
 a=VwQbUJbxAAAA:8 a=VabnemYjAAAA:8 a=ikUNC29xATLVvbRHIlsA:9 a=QEXdDO2ut3YA:10
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-GUID: eciExSBW6Z5etyS_FXvAwT9J1H3FgG45
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA5NSBTYWx0ZWRfX9G6GHcCKE12s
 F9jKslsacoawPnz/PXPLoKlq2WZ9eVooWbzmq5Zrh44Tr6+eyF3uNcjHz/SCd1ne4urj5At2iPA
 rs88KH8WGTlgxjv734xhlNxm9DW387U=
X-Proofpoint-ORIG-GUID: eciExSBW6Z5etyS_FXvAwT9J1H3FgG45
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01

> [Severity: Medium]
> Can the METADATA_PSP dst and skb->decrypted come apart after
> tcf_psp_act() has paired them here?
>
> The backstop in this comment only works if both stay together, but the
> fragmentation paths copy only one of them.
>
> Suppose act_ct defragmented the packet earlier, so
> tc_skb_cb(skb)->mru is set. A later mirred redirect then goes through
> tcf_dev_queue_xmit() -> sch_frag_xmit_hook() -> sch_fragment().
> ip_do_fragment() and ip6_fragment() build the fragments with
> ip_copy_metadata() / ip6_copy_metadata(). Those copy the dst and the
> skb extensions, but not skb->decrypted.
>
> This action can also reach the same state a second way.
> ip_copy_metadata() copies SKB_EXT_PSP without decrypted too, so a
> fragmented Rx PSP packet can arrive with SKB_EXT_PSP and
> decrypted == 0:

Neither path can be reached once the PSP fixes in net are applied.
"net: don't fragment decrypted skbs" makes ip_do_fragment() and
ip6_fragment() fail with -EMSGSIZE for an skb with skb->decrypted set,
before any fragment is built:

See

https://lore.kernel.org/netdev/20261124010601.3995693-4-toddfreed@meta.com

-Todd
