Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490632;
	b=E7LVm/XdKtmBauc9ygqjsjjibfseU3/U1kUiyBHaj0Wx2JbfNMLfh4pnTNQxmwqte0r4
	 r2639zVSF7jSEwrKMibDCMTRfTxB0XbgP93BMPd8w33qOZhZij/g/v+sspkN8DFI1pKxN
	 18AOjsTVi6G4VNH7TDUeF3040GyzwFm28V6hnB+RqSrR7m+JLFbCabbwilAZ2mZt11SQN
	 /Zi06Y7zo0/hIfFHZUWF+Ln7xcaUDSk5zrAzhdmZc8O3/CnW9qcJGRqMw3oTpUJPK7z/a
	 y+3x8CczU46xedDFLPSKkZdNKaa8Ebiymtp2SIRLot0nsiY0qEb6g5bBzn257jwHB5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490632;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1XhUQSJY0GJk1z9crNkFwRkA+sOURF6Myc1TWntfqpY=;
	b=aCWHeH8Co8xZwwKkhmP/xZ9ovF6tnoSjbp5v2ZpP6pEqbZQOmeWrhwZ64faQ2Zz2YCcs
	 fn3LUy7PKlvafEmgwphMjbvVSxz2KMkt4JNCmUj6qwdbHhI3wpLNM0MCH4GI9PnL3LL/h
	 H185/sUPvZMVZFrOynT9izuQtBsZpoRb9sNbq9jtshNfoST8LzIu63c/OzYI6Fc9homfq
	 I5mnhfqAc7oh+2Sx40bfQQSQEkZgxB70wYY8//5DLa5r9YrSGW8849csGz3hGA2MeI/qc
	 fWfkRspCFA/HU1fnqR0MyU0qTQQkZOkq01XV9gOcx59bNfDp5mrcEXuP6+F86YqP8/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=peYhVGri;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QWWRwl3f;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98932606A68D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:57:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98932606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=peYhVGri;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QWWRwl3f
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bAK63584283
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:57:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=1XhUQSJY0GJk1z9crNkFwRkA
	+sOURF6Myc1TWntfqpY=; b=peYhVGribsqYCvDPN4AJxFl9kzvbUKo93vERGPK8
	5i/L9I5gsLhdfmagzAdU/NImp4jdEilocebaL04qI/OQ++DaU/exssz/lPgB7RWX
	FejqCb0sUgcA/1TfEpayq6O75eXu3BFYOAYlotmbOVMVFE+xe6/r5wm2H9QTbFWz
	B3txcd5qZ4u+vpE/cNZTkecTffpr7FZdTQuLNuK6NGXBzqMJUIOpoTdocpNh6Z9S
	agBHaZVoQlWaoQj2vK8pYgFwTl10dWvwamef5jcIQwIQ5PN1VKk9uNK+/V0J6dX/
	e+3IkXYiazP5EBzHx7PDIZWm6zUmsa106H64W0R0f6Igdg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse74eep-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:57:10 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3869865a304so1004834eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:57:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797490629; x=1798095429; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1XhUQSJY0GJk1z9crNkFwRkA+sOURF6Myc1TWntfqpY=;
        b=QWWRwl3fXzWc7r6wWgFscB2pIbqtxVilxpyi+Nj9dU7dgfgIaowIgyBH921jZvwpWa
         B2g5YAGy/7FHoTygv+H0Cf7iItogLqmbryjTZOKoG0r3YfbO1bF16fWyE/yp3LDGFQak
         3J5J50CiWA7LdbuDXCfxrmcIZfh5NPX5tOAq/n48u73o0Hlj+Y0F/QYvW0QAU/g97cml
         eSXeNUw2KgCQICzvgTulM8iGAJgViavu8CiGqqe8NFR59dLKSqn9ugdW5+j5bXG2z11g
         4c7b1E6+/jCY7eq5K/GW39T3ljfVx96to+uMmFRm4TDBEnxOc+KoJrWFpUo0qnGgjjuy
         RJGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797490629; x=1798095429;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1XhUQSJY0GJk1z9crNkFwRkA+sOURF6Myc1TWntfqpY=;
        b=f0YXOZxAhVcymnc/CBvKyyXeDUQlbxEV4K73wouP1FewWNpY2o+mkuAIR80KSR0Kq6
         6gJKJjqQ+XTSOp7yBw68RyicoKFzQwN9DK072OW25Lts3rVzy+x0NyYKbPG6p7XbAhLL
         rW9LhAI2lLJ0dMHdry/a5qnNvMrcuZCa5qI0f0vK/O3KeBMjXsX3gi/29jUAHzdeP/3Y
         OFDkBlakkAlixgua/JdG6UcYJPMRX4RDxtqmTdGM5iVZnehJydMiJECrIsbsHrXLqq8e
         e4wCC+jFaxAk8vGKR7yDx5M15HX/NY7dR2nCjTjB3NiZDg57HyV39VvplYazH3KulkjX
         XWEw==
X-Forwarded-Encrypted: i=1; AL+hErFs8gJK6gT20L7wupiUmaHhfXz00nskR8ZxaegS+ECKgrXNbHcugHQrEFYOKHh4n3dVnrNmZVKPgxw0a2Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhqzgAtH2KRN7njJhLnMjZPtw/yMWfAikzPqxG1jw9CGEPIny4
	TBQUzLM50qfUK5PlxbXVDQ8fQUKVPFdHJhd7C2w3LmCNzmc1q3325c3lrv4OB2NFZJJZ1uZ8yuw
	vNNMn4jna0Gr0r5EFUTe9a31s9UBqtC52n83L9LRjvcDccb0KkI+lXmqgGOBkFt4bBxQ=
X-Gm-Gg: AZFdTZe2Q8drYeK4BQHJSwYJC+RSq/85ujEZahnigXz7PLY7mUPJBycLHCxGvW+nHjf
	UNr+CkC4PokYEU6sL1bsFYWeOFEH8QS3Gs+kZ3kfzongOZp0uJx2qJiqOToxJ3BA8bf4dXpnpok
	aLXOmUyxdTYveg8ESdHUEbVhZZJ983DZzubB09eysqV4317a4iWc+gt9H2+qaiFHHUSheliaCMp
	WiIuewi0lVavGy+bHugdqyfE+Bhe23/dJ2BohfotdE9WQVLpJhSc1Yn3jxO+/4fJvq87x2AEC6c
	4YL9gQBEzMxi4DlQqOHTF8Fvq3PuFCPctALREvWkbFuIa2zJyzAp9yW7FYV6i3742JmXpTbD98t
	FVyra2bCLlGckHg1Z8brregBpQcE3+bnwBKrK2esKKOZT2EEiOAt1rOZ7gZ+qZLWXFtdhFZebfb
	sJzW1rLOkPY0upGpai0lUfp4R2Gg==
X-Received: by 2002:a05:7300:818f:b0:386:c4f1:bbdb with SMTP id 5a478bee46e88-38a72612ac1mr1116136eec.21.1797490629267;
        Wed, 16 Dec 2026 22:57:09 -0800 (PST)
X-Received: by 2002:a05:7300:818f:b0:386:c4f1:bbdb with SMTP id 5a478bee46e88-38a72612ac1mr1116096eec.21.1797490628547;
        Wed, 16 Dec 2026 22:57:08 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ca5a3sm16861399eec.4.2026.12.16.22.57.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:57:08 -0800 (PST)
Date: Thu, 17 Dec 2026 14:57:03 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: Vinod Koul <vkoul@kernel.org>, Srinivas Kandagatla <srini@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soundwire: qcom: Stop accessing the controller while the
 audio DSP is down
Message-ID: <ayOHvwHYorjE2Ykm@QCOM-aGQu4IUr3Y>
References: <20261216135802.243329-1-shengchao.guo@oss.qualcomm.com>
 <8202d8fd-763a-491d-9f95-a2d19d544440@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8202d8fd-763a-491d-9f95-a2d19d544440@linux.dev>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNyBTYWx0ZWRfXyOSHeikquOYW
 0gZi5d6p8N/NlroDSJpUJL4YOZvx7lpPikKJxsh6SlPnJ0geR6Ix/M/tlT8PoyH9CYFveYYT2+4
 U/Ol7smek+fdy0uwPTutQ3s0mvSxGPw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNyBTYWx0ZWRfXwfR0bxN5WK7j
 UD+kxpwVqLdWGwM49f0zWLwZcfkxgLTDlHYAwCOYBZmOqyuPzYP0WDMfDtYMIfW6xd/bq+r8j2U
 WWXt+giu2I89uI4RmIdeggMAZEydWMwwpcMQdnqfYj++vJP/4PEIxzLA4NZMgYvW3Bwo/5BJJk/
 jpUkkrHupAeqlkD9Vf2S3mdGY8x0DyN4/ZaIWHmzs6UG7u4a8TooeXMOToXGCAxkJr8sMLfxGZo
 AY5sSYoA1n5IyYnpJDn3q71v+/BmqeeLqwsgYh2ocok6VPoxDLiSfYcdZMawjNFcUBSgcW7gU87
 XMyDzGoulRB4Q4MhkDIBoNezg2ED99bRvpbCi0ITabBVuCkR1+rANLztjHvqiZraMGeOCegW0Nw
 wCskZtX1O2KElq2T+X2MA1Ex1l0sNHZ01WY4yyK4A61iZ9AlZexya4WGJCGxHrSfLtVJFT00zPC
 Ez/7oAOF4RIwqpTIZLA==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b2387c6 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=a_TWyVPbv4Id2sEUNC8A:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: OnE8gb3R0hQRFvKltfG8ax7hNdpXe1wU
X-Proofpoint-GUID: OnE8gb3R0hQRFvKltfG8ax7hNdpXe1wU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170027

On Wed, Dec 16, 2026 at 03:26:19PM +0100, Pierre-Louis Bossart wrote:
> On 12/16/26 14:58, Shawn Guo wrote:
> > The SoundWire controllers in the LPASS can't be accessed while the
> > audio DSP is down. On the Lenovo Yoga Slim 7x, stopping the ADSP
> > through the remoteproc sysfs interface while audio is playing triggers
> > a hard reset of the machine about 10 seconds later, when the controller
> > runtime suspends and reads its command FIFO status. Stopping the ADSP
> > while audio is idle is fine, as nothing accesses the controllers then.
> 
> Maybe a stupid question but why are you trying to stop the audio DSP
> while something that depends on the DSP is active?

Thank you for the reviewing, Pierre-Louis!

Not a stupid question. Two reasons:

 - The ADSP can crash at any time, and remoteproc then restarts it,
   whatever is using it. Playback is the most likely moment for that.
   Stopping it through sysfs is how I reproduce the crash case.

 - The remoteproc sysfs interface lets user space stop and start the
   ADSP whenever it wants, and the kernel has no say in when that
   happens. Whatever the timing, that must not leave audio broken, let
   alone hard reset the machine, which is what happens today on the
   Yoga Slim 7x.

> This entire patch feels like the device model and power/clock
> dependencies between DSP and controller aren't quite right.
> > Register for the LPASS SSR notifications. Before the DSP shuts down,
> > while it is still running, stop accessing the controller and take a
> > runtime PM reference so that it doesn't suspend. If it is active, also
> > disable its interrupt and turn off hclk then. Once the DSP is up again,
> > suspend the controller without accessing it. Its next resume enables
> > hclk, which fails until the LPASS clock votes are restored, then marks
> > the peripherals unattached, since they lost sync with the bus or were
> > reset with it, and resets and enumerates the bus.
> 
> again shouln't you have some kind of device_link or a strict
> parent-child relationship so that the frameworks take care of power
> management transition in an orderly fashion.

I agree it would be nicer if the frameworks handled it, but I don't see
a dependency they could act on here. What the controller depends on is
the LPASS clock votes, which the DSP drops when it stops. The DSP is a
remoteproc whose platform device stays bound across a stop or a crash,
and it has no runtime PM state that reflects whether it is running, so
a device link to it would never trigger. The clock controller providing
the votes is kept across DSP restarts on purpose, so that its consumers
aren't torn down and probed again on every restart [1].

The SSR notifier is what other drivers in the LPASS use for this.
qcom-ngd-ctrl, the SLIMbus controller, registers for the "lpass" SSR
notifications, takes a runtime PM reference without resuming on
QCOM_SSR_BEFORE_SHUTDOWN, disables the controller, and brings it back
after QCOM_SSR_AFTER_POWERUP. This patch does the same for the
SoundWire controller.

> > +/*
> > + * The controller sits in the LPASS, which is unclocked while the audio DSP is
> > + * down. Accessing it then resets the SoC, so don't.
> > + */
> >  static int qcom_swrm_cpu_reg_read(struct qcom_swrm_ctrl *ctrl, int reg,
> >  				  u32 *val)
> >  {
> > +	if (READ_ONCE(ctrl->dsp_down)) {
> > +		*val = 0;
> > +		return SDW_CMD_FAIL;
> > +	}
> > +
> 
> and what now? how are upper layers supposed to deal with a communication
> failure?
> 
> Shouldn't the whole point be to *prevent* such situations from occurring?

Preventing it is the point, and the runtime PM reference does that for
the access that resets the machine today, the one in runtime suspend.
The check on register access is for the crash case: there, the DSP is
already gone at QCOM_SSR_BEFORE_SHUTDOWN, and the stream teardown that
follows when the sound card goes away still disables and deprepares the
stream, which transfers on the bus. Failing those transfers is the only
safe option, and the teardown carries on regardless, as the card is
being removed. I'll document it as that in v2.

> >  	*val = readl(ctrl->mmio + reg);
> >  	return SDW_CMD_OK;
> >  }
> > @@ -461,6 +481,9 @@ static int qcom_swrm_cpu_reg_read(struct qcom_swrm_ctrl *ctrl, int reg,
> >  static int qcom_swrm_cpu_reg_write(struct qcom_swrm_ctrl *ctrl, int reg,
> >  				   int val)
> >  {
> > +	if (READ_ONCE(ctrl->dsp_down))
> > +		return SDW_CMD_FAIL;
> > +
> >  	writel(val, ctrl->mmio + reg);
> >  	return SDW_CMD_OK;
> >  }
> > @@ -1862,6 +1885,69 @@ static int qcom_swrm_multi_master_setup(struct qcom_swrm_ctrl *ctrl)
> >  	return ret;
> >  }
> >  
> > +/*
> > + * The audio DSP owns the LPASS clocks, so the controller can't be accessed
> > + * from when the DSP starts going down until the clock votes are restored
> > + * after it is back, which is later than QCOM_SSR_AFTER_POWERUP. Keep the
> > + * controller from suspending meanwhile, as suspending accesses it, and reset
> > + * the bus on the next resume, whose clock enable only succeeds once the votes
> > + * are back.
> > + */
> > +static int qcom_swrm_ssr_notify(struct notifier_block *nb,
> > +				unsigned long action, void *data)
> > +{
> > +	struct qcom_swrm_ctrl *ctrl = container_of(nb, struct qcom_swrm_ctrl,
> > +						   ssr_nb);
> > +
> > +	switch (action) {
> > +	case QCOM_SSR_BEFORE_SHUTDOWN:
> > +		if (ctrl->dsp_down_pm_ref)
> > +			break;
> > +
> > +		/* No transfer in flight from here on */
> > +		mutex_lock(&ctrl->bus.msg_lock);
> > +		WRITE_ONCE(ctrl->dsp_restarted, true);
> > +		WRITE_ONCE(ctrl->dsp_down, true);
> > +		mutex_unlock(&ctrl->bus.msg_lock);
> 
> yuck. what does the lock used for messages on the bus have to do with
> power dependencies?

Fair. It was there to make sure no transfer was in flight when the
controller is marked down, but that isn't needed: after a crash the DSP
is gone already, and on a stop it is still running at that point, so
an in-flight transfer is still safe. I'll drop it in v2.

> > +
> > +		if (pm_runtime_get_if_active(ctrl->dev) > 0) {
> > +			/*
> > +			 * The DSP is still running, so hclk can still be
> > +			 * turned off. Do it now, so that resuming after the
> > +			 * restart can only enable it, and access the
> > +			 * controller, once the LPASS clocks are back.
> > +			 */
> > +			disable_irq(ctrl->irq);
> > +			clk_disable_unprepare(ctrl->hclk);
> > +			ctrl->hclk_released = true;
> > +		} else {
> > +			pm_runtime_get_noresume(ctrl->dev);
> > +		}
> 
> that's also weird, the use of get_if_active() and get_noresume() on two
> sides of a branch doesn't sound good to me - all kinds of race
> conditions could happen.

Agreed, a runtime suspend or resume can be in progress between the
check and the action. I'll rework it in v2 so that it is serialized
against the runtime PM callbacks.

> > +		ctrl->dsp_down_pm_ref = true;
> > +		dev_dbg(ctrl->dev, "audio DSP going down, controller disabled%s\n",
> > +			ctrl->hclk_released ? " while active" : "");
> > +		break;
> > +	case QCOM_SSR_AFTER_POWERUP:
> > +		if (!ctrl->dsp_down_pm_ref)
> > +			break;
> > +
> > +		ctrl->dsp_down_pm_ref = false;
> > +		pm_runtime_mark_last_busy(ctrl->dev);
> > +		/*
> > +		 * Suspend now, without accessing the controller, so that the
> > +		 * next user resumes it and resets the bus. If a peripheral is
> > +		 * still active, suspend once it isn't.
> > +		 */
> > +		if (pm_runtime_put_sync_suspend(ctrl->dev) < 0)
> > +			pm_request_autosuspend(ctrl->dev);
> > +		break;
> > +	default:
> > +		break;
> > +	}
> > +
> > +	return NOTIFY_OK;
> > +}
> > +
> >  static int qcom_swrm_probe(struct platform_device *pdev)
> >  {
> >  	struct device *dev = &pdev->dev;
> > @@ -2051,6 +2137,18 @@ static int qcom_swrm_probe(struct platform_device *pdev)
> >  	pm_runtime_set_active(dev);
> >  	pm_runtime_enable(dev);
> >  
> > +	/* Only an MMIO controller is in the LPASS */
> > +	if (ctrl->mmio) {
> > +		ctrl->ssr_nb.notifier_call = qcom_swrm_ssr_notify;
> > +		ctrl->ssr_cookie = qcom_register_ssr_notifier("lpass",
> > +							      &ctrl->ssr_nb);
> > +		if (IS_ERR(ctrl->ssr_cookie)) {
> > +			dev_warn(dev, "failed to register for audio DSP restarts: %ld\n",
> > +				 PTR_ERR(ctrl->ssr_cookie));
> > +			ctrl->ssr_cookie = NULL;
> > +		}
> > +	}
> > +
> >  #ifdef CONFIG_DEBUG_FS
> >  	ctrl->debugfs = debugfs_create_dir("qualcomm-sdw", ctrl->bus.debugfs);
> >  	debugfs_create_file("qualcomm-registers", 0400, ctrl->debugfs, ctrl,
> > @@ -2082,6 +2180,9 @@ static void qcom_swrm_remove(struct platform_device *pdev)
> >  {
> >  	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(&pdev->dev);
> >  
> > +	if (ctrl->ssr_cookie)
> > +		qcom_unregister_ssr_notifier(ctrl->ssr_cookie, &ctrl->ssr_nb);
> > +
> >  	if (ctrl->mm_role == QCOM_SWRM_MM_DEPENDENT) {
> >  		pm_runtime_disable(&pdev->dev);
> >  		if (!pm_runtime_status_suspended(&pdev->dev))
> > @@ -2161,15 +2262,53 @@ static int swrm_runtime_resume(struct device *dev)
> >  	int ret;
> >  
> >  	/* no bus of its own; the primary restarts the link */
> > -	if (ctrl->mm_role == QCOM_SWRM_MM_DEPENDENT)
> > -		return clk_prepare_enable(ctrl->hclk);
> > +	if (ctrl->mm_role == QCOM_SWRM_MM_DEPENDENT) {
> > +		ret = clk_prepare_enable(ctrl->hclk);
> > +		if (!ret) {
> > +			WRITE_ONCE(ctrl->dsp_restarted, false);
> > +			WRITE_ONCE(ctrl->dsp_down, false);
> > +		}
> > +		return ret;
> > +	}
> >  
> >  	if (ctrl->wake_irq > 0)
> >  		qcom_swrm_mask_wake_irq(ctrl);
> >  
> > -	clk_prepare_enable(ctrl->hclk);
> > +	/*
> > +	 * hclk can't be enabled without the LPASS clock votes, e.g. while the
> > +	 * audio DSP is down, and the controller can't be accessed without it.
> > +	 */
> > +	ret = clk_prepare_enable(ctrl->hclk);
> > +	if (ret) {
> > +		dev_err_ratelimited(dev, "failed to enable hclk: %d\n", ret);
> > +		if (ctrl->wake_irq > 0)
> > +			qcom_swrm_unmask_wake_irq(ctrl);
> > +		return ret;
> > +	}
> >  	enable_irq(ctrl->irq);
> >  
> > +	if (READ_ONCE(ctrl->dsp_restarted)) {
> > +		WRITE_ONCE(ctrl->dsp_restarted, false);
> > +		WRITE_ONCE(ctrl->dsp_down, false);
> > +		dev_dbg(dev, "audio DSP restarted, resetting the bus\n");
> > +
> > +		/* The peripherals lost sync with the bus, or were reset with it */
> > +		sdw_clear_slave_status(&ctrl->bus,
> > +				       SDW_UNATTACH_REQUEST_MASTER_RESET);
> > +		reset_control_reset(ctrl->audio_cgcr);
> > +		swrm_restart_link(ctrl);
> > +
> > +		/* swrm_restart_link() only enumerates without clock stop */
> > +		if (!ctrl->clock_stop_not_supported) {
> > +			wait_for_completion_timeout(&ctrl->enumeration,
> > +						    msecs_to_jiffies(TIMEOUT_MS));
> > +			qcom_swrm_get_device_status(ctrl);
> > +			sdw_handle_slave_status(&ctrl->bus, ctrl->status);
> 
> this is super-odd, this should be done by the SoundWire core. Drivers
> aren't supposed to deal with enumeration and device status directly.

This is the sequence the qcom driver already uses: the controller
enumerates in hardware, and the driver passes the result to the core
with sdw_handle_slave_status(), in probe, in the interrupt handler, and
in runtime resume for buses without clock stop. The patch reuses it for
a bus that was reset. A core helper for re-enumerating after a manager
reset would be cleaner, and I'm happy to look at one, but it would also
change the existing callers.

Shawn

[1] https://lore.kernel.org/r/20261130075333.43354-4-shengchao.guo@oss.qualcomm.com
