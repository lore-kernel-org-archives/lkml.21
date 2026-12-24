Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110069;
	b=tGrBXTOAKy7SR5fCxlPdIkTMVnh7/DjSOz+ycDO7KC+QuLHCOaR9wrRUBo8xNscUzq9U
	 lfd8oQMADnbnoLZUu/wTp4UEwYWt8cs7dtXIwT2HP691fAGL135qA2QsBP9QKADZXPBtu
	 +28D1BfSOJIxzxDPStJO2I5UZKB262hC9u0avsLXEWwV/gpVuxn0F67nVDRORW6AF2T7y
	 YG918RkDCVvGm3pvnkMTdvQrk0pXSB1KPcmasq3jaKgbzYtu54BEkzdlsjq/7DoyyN/pA
	 J0AzoBXi9Gz+c6ekUSq5uTjNq7013IPcXpFonnWgEd4O8M+hrW+EBcisDQRarY/xdGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=c9ed3SnLIZtCy6OYtNzbhCKRAYnYa5nSey8Hrx2PzTo=;
	b=XuQbPPbx0+hjpdZkxxQcRZq2f5CI657nBdq1vrviIlkfmdSMyzDGfuKdxupaSSMFuhWq
	 JkSQ+Lbw/T2dtee41/Gq2iyvEOEHtYzzHY0mLvETVjqtFtjvuezZR3W1FJPqu2pz/W/ZK
	 l0lXtp6bghKjhwHhdUkcYdXCzDPUBaQT5+KG8UJiKWfYUvYD1RqzFDTvyCfcLcZ+1IkWO
	 GUnVdHElWy8JVgq7ggjEIsrOkaMX7IYpjq7xcFkkp/o7IMWNKNqtzY4jAfrkXj580ppCV
	 q7NdqPIT0ZS8vQvuA4BaNUIKipAEQ0e7B1M1LiE2OQz4g07z2VCotb0RHB4Ii7HlF/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BwRAWVyf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GAmctM+J;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1436E606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1436E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BwRAWVyf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GAmctM+J
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93qOL008966
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:01:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=c9ed3SnLIZt
	Cy6OYtNzbhCKRAYnYa5nSey8Hrx2PzTo=; b=BwRAWVyfp/u7tpoAWobscWOtDcv
	R40uTaIk1rEy460H8BCBSh3yIKTHgcGQijUnpcr9z6o3mIqvjC/las9vQtgxAXdi
	fp1zRZxgv6fmIt1skfoQRtQKFCz74ET68r8xJTTgawd2dcUBio+XW3TTmYSGbUBq
	veAjQg8u/6tFXXgWcTaqCI+hUWbrL4yKDD/uAf7TG5HRvw2Cs7iHpfrpq3xPg77P
	T34XXpNuOeXb4Cdjkd+e116OZgyljkJ/9d71SAFnz7JU9XyIFCIPyKs0yOXjJWVq
	DKP0/KYBiLSsRbNh7M2MdNmqRhEBsE4XS3EcIwCdB7uC714L4dSruu8iluA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfbcuhh0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:01:07 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f7b17fa68bso9931575ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:01:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798110067; x=1798714867; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c9ed3SnLIZtCy6OYtNzbhCKRAYnYa5nSey8Hrx2PzTo=;
        b=GAmctM+JfoGWjktbKAdiYv52YvrzHLKi3EIohtfMDySCtXDapoRFwXgslq7W1/jQqC
         Dixz2cdGsGzLvWFB0yi8vfDcY1mkamP1MpgJFN+ItHG3ygyeEelxCVcJkpnGOfubREt7
         omU8jAQnJNo8D+fRoL5SiFoNlzJ8S2Hoj1S45+MFjd80DBuWpY8rksd4CzacpywMqF3p
         xEIl+QCkE+Ko+TRS2+OwdgDqTdPwGO5+0J3kOkVQmrbNE5HcDt9KNglj5JhdzT3GE9qC
         qo3Wv8FYlWR81v9vqNTzlkA0uHqFkkxQic2IpY2nSBDKNXd5xW9a8aZ23QhuJgODwKh6
         D50A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798110067; x=1798714867;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c9ed3SnLIZtCy6OYtNzbhCKRAYnYa5nSey8Hrx2PzTo=;
        b=cqCSHFpKx6LPu9q+W8RQ4gRKBba3OEwYsyGygll1zK/zyZUJbNb2ecLXROE2rnt9sq
         KvcjcPG9h3lrBVYYAVMnILdVB/vZw6OmwS56JCz64nCQnIgiC5ht1T2HEYktSVTUZd3o
         C+KLcyb5u+muWzVkWEsh2TEKzolxOJHMM5fp7Jw256zhDIrGlKyDj3tlNQy7zEWEC+Ug
         zdCiggSukSCEMF35oCAGJoGqTRA1qNZ3ihL8s9yFSz3esUS4AsU4e8xTn7TZr3HoRQfp
         ic2rvt/Ggj4OSdCGUyqisnbghTmwxax2PRIuk+L4Ehc1/0WrLjj2SS3nfRjuW6uYabHw
         HPyg==
X-Forwarded-Encrypted: i=1; AL+hErG5CuVqldP74HdQygy0uCmvPQwzID1t0jDrJ8x0K/+vxVhKJs+JJof2X9G31MnwF1G8Udz8mXEj5TG/KmA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDY94pU1bhLu/A2lOHTIpdmU+7PsIdsIZepaFeh6vk1fpabAAL
	lGOdG+lVtNvXmTVf24K34wioQkSjYxv9iQvjLjr04Yqf/3GVwAX5vIWJY/dK+kEwPF2ej4ebpqW
	vgcdyncOsCxD/quFK4hihQN1B68YdoMM6Q977VnH6gIKj2N1krUcI1/KaF3vWcJHByio=
X-Gm-Gg: AZFdTZduo6OyaDkEJGCIizLF8XnogH4KTMeMpS2lxAwgpV+Q2nrsSbzHen5Y3bGqGIy
	GY9L8Iu0cDdXE7MJKu0MJBqfj9/YHI5qeBYdyntL/ZRE+dD90sRJx0lUQMLEuRJBSvPa0HmKL3o
	HRrK5YJ7DvtCLpHxQxnqpDhYTKVX8h0cDgg0NLYAgfi7oziowTEiHDbCQrSULvvpMqrmWKbfTSm
	Gstv4cEWG19Eflh02AY4GKn1MRVqlQw4Bqtcu4gG1SUYFx60bxMunID4WRTXJYMv0AqIKzT4UfG
	901ulVdLA0E+DNjfBqx3p749AiuSt0tSl9Wjyicgw/x2NsoAtR4IOBtOk5Mhk/eCHLoZq4Eg06L
	E7k0AgNi/H9Neb105EV94zTel8w9iMRqj+P344lwsZhh1hhtY3VS3yggHy44OtAhAcXeP4dRsnU
	g+hl0=
X-Received: by 2002:a17:902:f651:b0:2ee:1f51:32ea with SMTP id d9443c01a7336-2f77232060fmr70239195ad.25.1798110066711;
        Thu, 24 Dec 2026 03:01:06 -0800 (PST)
X-Received: by 2002:a17:902:f651:b0:2ee:1f51:32ea with SMTP id d9443c01a7336-2f77232060fmr70238815ad.25.1798110066171;
        Thu, 24 Dec 2026 03:01:06 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0644bf3sm106783915ad.70.2026.12.24.03.01.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:01:05 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: sudeep.holla@kernel.org, cristian.marussi@arm.com
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        bigeasy@linutronix.de, rostedt@goodmis.org, clrkwllms@kernel.org,
        jenswi@kernel.org, sumit.garg@oss.qualcomm.com,
        justin.chen@broadcom.com, tingwei.zhang@oss.qualcomm.com,
        jie.gan@oss.qualcomm.com
Subject: Re: [RFC PATCH 1/3] firmware: arm: scmi: mailbox: Use a semaphore for chan_lock
Date: Thu, 24 Dec 2026 19:00:55 +0800
Message-ID: <20261224110055.2974815-1-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-287187@kernel.org>
References: <sashiko-outbox-287187@kernel.org>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0MyBTYWx0ZWRfX/9slImqA0Bdm
 SWHfLEOSdNVu7Hika4Yyn0vjrPH/24ml52/jD+DeRmF+eUkYdFia+F1Fkst9djrnhdOe3Y9i9P7
 HuE1GIIV2EpmXM+Axt9mogjHVvFal2Y=
X-Proofpoint-ORIG-GUID: YTT9we5aXCnNxKASz0I_C9OmucQ3eowZ
X-Proofpoint-GUID: YTT9we5aXCnNxKASz0I_C9OmucQ3eowZ
X-Authority-Analysis: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b2cfb73 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=7gAuxjhtCFJPv6JdQp4A:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0MyBTYWx0ZWRfXwZ7OtpFDTf5B
 oqO4f4IVmb9CRji2RSZw9aVsdOnGaPaNd3IXC4wVz+Zcl/6CZk8JPryn17692PFea5OpB0U6hYH
 Ck8u3d1fXcBC7jurWQEODVdjR73vxklk66ntkyzKu1E8Nz8Cf9cgZoxucWT2TB8+aH7ofWQ/Eju
 sNwKuKqOMpsQKheXLAMx1iD9uxItZDOIHCafteT9TijTIfSN0eCy6yZwvnL/4C/lwKFwImZxWZj
 BKrXYHWHnXaj6D5Hpjvyjjv4qGp+ogdSLxLCwej4L9beJiu9/9dr4w/YMudlnZCyl7Iu0H5G24U
 R4zlehd+zQktGYrf3ShiBVA8zgGNBm5SeXw+5hlHepcLLeJ4OmHjsS6qiB3/spQpTUpZBFt1JbC
 mlkqx+MFRSsDBaqhf8MRJwVD6B4wDpQAQNMMWsZ9jdnFeIRFr1Q4Gogerkx/flhmC/IWwM4JGfT
 CZH3k04j32hN8Ozby2w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240043

On Thu, 24 Dec 2026 10:23:37 +0000, sashiko-bot@kernel.org wrote:
> Does replacing chan_lock with a semaphore regress PREEMPT_RT scheduling
> and locking latency for normal SCMI mailbox users?
>
> Without priority inheritance, a normal-priority holder preempted before
> mailbox_mark_txdone() causes unbounded priority inversion on PREEMPT_RT
> for higher-priority callers on a shared channel, such as the
> SCHED_DEADLINE schedutil worker (scmi_cpufreq_set_target() -> do_xfer()).
[...]
> All SCMI mailbox users pay these regressions even when
> CONFIG_ARM_SCMI_RAW_MODE_SUPPORT is disabled.  Fixing Raw mode to acquire
> and release chan_lock in the same context, or keeping struct mutex for
> normal transfers, would avoid this.

Agreed. The semaphore takes priority inheritance and priority-ordered
wakeup away from every regular transfer, also on kernels without
CONFIG_ARM_SCMI_RAW_MODE_SUPPORT, only to accommodate Raw mode. The same
applies to the OP-TEE and SMC patches, so I will drop the per-transport
approach.

(Adding Sudeep, Cristian and arm-scmi, who were not on this reply.)

For v2 I am looking at fixing it in Raw mode instead: let
scmi_xfer_raw_worker() also do the .send_message(), so that send, wait
and .mark_txdone() of a Raw transfer all run in the worker and the
transports keep their mutex. write() would then only queue the transfer,
which matches the intent described in raw_mode.c of not leaving the
write syscall pending; today it already blocks on chan_lock (and
deadlocks on PREEMPT_RT) for mailbox, OP-TEE and SMC while a previous
Raw transfer is in flight.

The side effects I can see:
- a send failure can no longer be returned by write(); it would have
  to be reported through the errors entry or the kernel log;
- today Raw transfers are already serialized per channel on mailbox,
  OP-TEE and SMC; with a single worker they would be serialized per
  instance, and on virtio and PCC they would lose concurrent transfers;
- a pending delayed response would delay the next send, unless the
  delayed-response wait is split out of the worker.

Cristian, Sudeep: would that direction be acceptable, or would you
prefer another way to keep the lock acquire and release in one task?

Thanks,
Xin
