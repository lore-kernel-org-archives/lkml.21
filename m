Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721085;
	b=c/Go8QjBwgtmiRvb519io0z2Or7rBCk8TBPWajnOdKFR3WdLQ8NBAbUJbC6YoB70xlsQ
	 31XEHnm6c57jrmpydOoRO6krKzsGqHiZuFHeZCQ70Ku3Uo5o8OJ9WSYm9SrEjDzk7OE77
	 LqPI9Dg/iJsQdl68d6sclYfNeR64wYiXBKvoz0ywccKluKhRdspGTGBoNB2GHdQNzJxrb
	 u8S6w9cY1EfCChUioPLS4DVsH1HCb8JDpQQQRbeVLzAJrStEzM0K3SP/JaDTJPS2/RNSJ
	 4pYGWBU00ucnDFCt+ch08oyEXTHxcee4XF0P7hbM4RyQD+Pqn7DK483eRPTVJrtDlFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721085;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tUrIRfn7dTp78EEPhNAKrGAHpBnmUNuIP4C9bKmSNe4=;
	b=PVPD7mo0E0ElZXuBCGr+54JqB/WiWF7eJFBjr2r5uupnKH/FzzM3lq0ZLyK5lzE8g4ek
	 f3cHC9VjiOP0Zl5YfPBCseaK/RgPtIkq1q3FsE+iXtGHnc3piflPh88OOlkirO/Xmh9u1
	 hdNDKKJPYLNnbTcmIFAfpDevZx02AenGzk6iF7c26JM65yzvVYahIOk7oSbJ9e6tjtYEU
	 l03PP/A9B7MYwKF+iQB7axwwtjKjKVBwdT/tBaBf/yHqaqvZ7iaOi8PmaFyS7knl9IbS+
	 01f62jnxl4i6QyE6+06ibii5p3+Jnnsm4sTcWnuQyQV3k+4JY3rAZf5K8xCIJgLv0UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C7ww5hFO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jVhBGr3q;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4137A606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4137A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C7ww5hFO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jVhBGr3q
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B86OMul1776120
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 09:11:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tUrIRfn7dTp78EEPhNAKrGAHpBnmUNuIP4C9bKmSNe4=; b=C7ww5hFOTfRrxGLm
	W3L2rKvm+Z8TxPVlKmIoYO0Lv9yV5YL/V6quxTM/SPvkwqFhdLNHKFntTq6CIZ4C
	CCU64OiVGSkjZQ114AA19QlkllvwrdUVqOjbSiTuQzuKzgYEkPoUTNXeMl6yo9gW
	lBkSyLo0AUvTkO+tDAUf5XdAt8wDzql6OcNGjk1PAqDHwPQ/aXNvXpP3xGFcxFrf
	6i5ZGOXbBYd0wIAIJWbHC+H0172YwWEtOHXdDIfbyjemORAN/lI/e7ih9nUw1k54
	0PopGuIMIjATYt5NQoRhBQVRlQ8oFS8delC3C5mGcchnA4/rr0jAM5FcyBb13wE4
	bpdNDQ==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hmadga-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:11:24 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9907de400a6so599110241.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 01:11:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796721083; x=1797325883; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tUrIRfn7dTp78EEPhNAKrGAHpBnmUNuIP4C9bKmSNe4=;
        b=jVhBGr3qMh3A2i3sGhG7cAJlzdsVTKz0e3HGgndu/iV9i+1m6eFPpQPB1moWrEEv18
         EQX6yMimcrxvPe+ZFRLiJDTWx86sRP6Pj9JO83UbaoGsoZqVNdZ41DK4D40NsetCpN3J
         GWCoRQpbxSSFts+0YdAi1k33CSwgKHTmDqDoA43tHuYgEfNh/EV8Jtt5hj90VqxBwUxd
         CG52i3Ciyq2+plYzTqLwwrSa5HZXS5w2XIZSEUUhT5WsV+S172NViyAgePLJBlYgGmI6
         JMvSRk076Zpu8Uqkes4qD3IXqQqcnlzSBHUa+27PvApQihg8IzGNBvPrZDpGSmT3ZZZZ
         VeZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721083; x=1797325883;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tUrIRfn7dTp78EEPhNAKrGAHpBnmUNuIP4C9bKmSNe4=;
        b=ep5aSGkIpg5XL+JoSOQIEXfb/7wgcuIraveM1UuvEimhANZtdDH9aTt7b8bNHgJHnp
         3ZxgLTBHiJcZoArRZpI5nQqS70mZ4JX+OW1B+8JRrgdcMKovwexsje6CY8cFLYB+KBWZ
         3p6MAobk9h4UOhDiAPVU6qlyy1zOupApe3U1KML/Sas5kFgmeYMN1cLuGmZXWHo8DgJN
         qtqZCtScxK/iR0labXYhHDL0E4MGh0SKkEwLFqJCDVjTpmRSH1w16akRu6Opi0AbkWp8
         L87MVl1tDW7eqeQzWsnwgIJ5kkf+ZdpZjULD12BRhQ0cRthXcQCGegH6kYbLuFC0xS2t
         nCKQ==
X-Forwarded-Encrypted: i=1; AL+hErHMr5/G/gh3CRpwFJadjyWdlmaeDrFqIiNNQcHU3hPtp9sUbALR5uknHBqKvZjiMcRoh58igEQzwuV6E14=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbPRJ0r9H7c9i+8sSNvipgjTtuq40LG9f8D0dESkurpL6dPCUD
	JSHj+0r1WFhCTzJ+TbawYs+KtthOqrcDbF2H4fuH553G3bhOWBEkFtprg07VM8qPTT9vEMLlpeD
	yTdJhChfGPpAeVPbDlV9hWhgLdQd4tGi/B/bxVe0lLyCav+VEVqQ+33oFPLijm49IF5MEVXSKn6
	s=
X-Gm-Gg: AZFdTZdunWSWHnTsH7eaJOYbB9kVx5PmdnMuXudZKsJJJcznb/Ej0QFeQ/u4D2A9T+h
	YeYWP+EDTzJ7sdeuV3bGaHAfnrZ+y8vAWeFBzdn+oAdhPcOn1ON2/akwcOzIKo6Y3EoatqFNMOf
	mNHxgtRxtnrSePXwOGTpCCYIIlPIXcMZ+JQ47O6CD0h7nvjVP8QemOAUOK4XLoSWDRghkld2Yzy
	fhTTaxI327x9Z7xePm1d6mo7+wDzsRDEhqlyF7bxHpwqYY3tg+LZ5AGHB4t8C8npm5dYpmDx2Hk
	3Kx47+Kk5C9U986/zrrnn2Eq0WHA/yseDasDYYpXtpwLF0qdXPk71d7aD3fhLU1QYj4Mzu3k69L
	lAh7xi9JAmVaB19gm4GcUQy024PfQxUM8Cwfk4574/lQDbbr9xseNGORA1O0h
X-Received: by 2002:a05:6102:26c2:b0:7db:c46:20e2 with SMTP id ada2fe7eead31-7db0c4623b0mr8020518137.21.1796721083130;
        Tue, 08 Dec 2026 01:11:23 -0800 (PST)
X-Received: by 2002:a05:6102:26c2:b0:7db:c46:20e2 with SMTP id ada2fe7eead31-7db0c4623b0mr8020489137.21.1796721082436;
        Tue, 08 Dec 2026 01:11:22 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f3635csm29817402f8f.26.2026.12.08.01.11.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:11:21 -0800 (PST)
Date: Tue, 8 Dec 2026 11:11:20 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Maulik Shah <maulik.shah@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soc: qcom: rpmh-rsc: Write the sleep and wake sets again
 after hibernation
Message-ID: <kf7shfcemqngl3qmpzzemg7ts6d4fjnnldae2bqbuszy2zhjbg@nx6ov26otdbb>
References: <20261120-soc-qcom-rpmh-rsc-restore-hibernation-v1-1-3ffd45c9c55a@oss.qualcomm.com>
 <ee89da6e-7705-488e-b3c3-edd114bc0eed@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ee89da6e-7705-488e-b3c3-edd114bc0eed@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=GdSCDgXL c=1 sm=1 tr=0 ts=6b17c9bc cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=4m8YmaTEpfQyUPTjQFMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX1D7Hpzpe1wJE
 EurYubuo6P8kYnGfWIIpet4N691Y1Y9mQJjiK71q50XAeTaYtAdmMjm8Sk3mdOznWnxP7YA0DSA
 BWGCi3u/RZblWkcc20mag/SPyKsYsro=
X-Proofpoint-GUID: Vgcv4ohwnBZ7kH_M4MJrIWSoho8cWZI3
X-Proofpoint-ORIG-GUID: Vgcv4ohwnBZ7kH_M4MJrIWSoho8cWZI3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfXy9A8FNgfe4GG
 D3CgZjDysmD9uy9cpX90k2mUS4zqkr6b7XVgSbjS0ZSIuz5kEndwh2eVrgp0x6zBvvC4afiXyn7
 E9IxPEE/KidNSfiPvP55Qo4XXkTw5s7L4rQxjVUaGXRzkCj+v6dUIdcf09r/kmnPmBmdE8QHll8
 vrUdsoFknMcshltOF8EaRQ8FCAMfmGO8o/lCIerl5a/lXiSW0emm1nq2fEyTcoeeYFcKtlz01FH
 aliQkpfuyFc27juSff8Zk7fkRUTSi0CTA4xYhM14x6vAiMDqGu9igBNdq2kS+S+8Qc3Simygmm7
 Um2vK6g6mPMEAsEI1iFwFvSQHHDqZg69bx3YXb/2+raJ89aeeO2Ai0wHpk3efGwXZIZhIv4ni8I
 l1rN8kax6f/IiBlQTpASgfKn9CoDpE+K4FvxfROepllnbrXgo2RhMmcdV3PPcRPgd+ocbEsb5yn
 Lqa2Bqgvcr08ccOTGLg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015
 suspectscore=0 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030

On 26-11-30 10:49:13, Maulik Shah wrote:
> 
> 
> On 20-11-2026 20:38, Abel Vesa wrote:
> > +/*
> > + * A hibernation image is restored by another kernel, which filled the sleep
> > + * and wake TCSes with its own votes. Our cache still says they hold ours, so
> > + * rpmh_flush() would never write them again and the next power collapse would
> > + * use what the other kernel left behind. Write them again before that.
> > + */
> > +static int rpmh_rsc_restore_early(struct device *dev)
> > +{
> > +	struct rsc_drv *drv = dev_get_drvdata(dev);
> > +	unsigned long flags;
> > +
> > +	spin_lock_irqsave(&drv->client.cache_lock, flags);
> > +	drv->client.dirty = true;
> > +	spin_unlock_irqrestore(&drv->client.cache_lock, flags);
> > +
> > +	return 0;
> > +}
> > +
> > +static const struct dev_pm_ops rpmh_rsc_pm_ops = {
> > +	.restore_early = pm_sleep_ptr(rpmh_rsc_restore_early),
> > +};
> 
> Its very likely that client would have already send a new/updated vote before the restore_early phase,
> for example, PCIe maps its .restore_noirq same as .resume_noirq,
> 
> qcom_pcie_resume_noirq()   → icc_enable()    → qcom_icc_set()    → qcom_icc_bcm_voter_commit()    → rpmh_invalidate()
> would have updated dirty cache flag. So this callback be needed to be moved to .restore_noirq stage or even before actual voting re-starts
> or the idle low power mode happens.
> 
> For the RSCs using the CPU PM notifier fallback (not using power-domains property), When the saved image resumes
> cpuidle gets enabled in syscore stage.
> 
> syscore_resume() => pm_sleep_enable_secondary_cpus() => cpuidle_resume(),
> 
> If all CPUs enter idle while device restoration is pending, the last CPU can therefore reach rpmh_rsc_cpu_pm_callback()
> and rpmh_flush() while the restored dirty flag is still false.
> 
> so need to re-set this dirty flag in the syscore ops, resume callback.

Right, cpuidle is resumed in pm_sleep_enable_secondary_cpus(), before
dpm_resume_start(PMSG_RESTORE), so the last CPU can flush with a clean
cache before restore_early runs. Will move it to the syscore resume
callback in v2, which runs before the secondary CPUs come back up.
