Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928403;
	b=C6dTQJ8bZYc1g797ry354GRWhCOdGxx6kn0pKMgUF+Z93dZ+PhWXpdvyJnF8bS6SjQDV
	 +0bJRV/eK4iRBV6Awg9BtiVHfxjllaNgjLHBw9Zmwg2A5E7w7PjWeXiic2OgYcFxHmj/O
	 IbcrWYe1S5OEpChO3Urc20YtfHTNNyJlYq9LyzY0YO9kGDAdvg3X2jLz1xRG2nxCcqny+
	 rRu0lwomfSQ9vaPenEI/UUIXDUw4tLAiesc1z4Upvh+0DyjFTQ9i96uN4TgSsMQljztSo
	 +WEQsC9+SqnKQe3X0NgsK3sbvdjt0iKPMPT+omBKNzHdRI0thZodRbHTJZzZrawAGHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928403;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ldLyL5H19xAB6a18K2ZnNHsNWQHNm3OdEs0UBLuzoxQ=;
	b=HD0mOG9JAEQ6yYUbMd/4D7RdSa9+nM87Dc2cWNplQKB601Y1bKlgZAeJkvm8XKh6fjcX
	 hfpUHj1SOQ6oaR3qmi+Hur4TBDKzKCQbFO9rIXXP/23VMytRWf9hdUA8vxWbcRmDCf7aL
	 nopBoHjt5o8E/bL1mEtizzz0k656F5duf7eV7B1/ivdCj7yHsCUJKZ1k1nwaELyWQ11v7
	 KtlJ75pVGSFfSyjZotEOQHZxaNiXZNOuphD9BVXKZcPh/dyx1Sz8cxrmk+Cq4Q5EtPvC1
	 RlKajW5Exidmv3uvNyUY4JCs1ZIj2aGSvPC4HkYer1zX3hCEdRtI4E6g2bj2RdRn3dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N7MzThuf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="RKMQ7AH/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88632606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:46:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88632606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N7MzThuf;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RKMQ7AH/
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAHS0EQ4012860
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:46:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ldLyL5H19xAB6a18K2ZnNHsNWQHNm3OdEs0UBLuzoxQ=; b=N7MzThuf9nq83wHu
	4/t78+ZYQ/QZonQk8wvi1+V0oi6p9KUBneB3VCEV5dP34PnHyYWWkh8aXpitQ5k3
	Kaz3d8Mm/DK0MWJjihteKLq2wMhVaXrGDlvmpGPClxkeFK3hwG7F7LBy2h4PTpOz
	ItLSllH7yXTmwMW9Ne6aD7ENrJ3LcvoVFHKWprSEYcwnovWgDzglVQAGUpp+VT9p
	o5R2FMKR0XdZTTOwF5LDMf1c2Fwc5+tcKGcY/UzgEVSClu9vG6ftBZQSy7KIoCtE
	h7t4+DYT7Fcd8YvXKOf3MO2Vdmk3Epl0iimQ19PQ+/nDYyFHmDsGTLCs6aKaRSbT
	4jPS7w==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpjeb9yk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:46:41 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-382af5cfc58so114819eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:46:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796928401; x=1797533201; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ldLyL5H19xAB6a18K2ZnNHsNWQHNm3OdEs0UBLuzoxQ=;
        b=RKMQ7AH/mUqGT3slcJIrz+6gF1MdxRnWTS6bJH6FH6iazi5+tHl3rRnf9p2W1IIfhw
         9TaAeWMCScS/8Y+sjhPuzyDnWts5FqwofKuT/x8yeiMD7s7msibbP61AYK2EC4slDcfA
         SBquqy98zaTAuCRR4ictcTHm9NBntTopnieqJntG/BTzjmEHTFdTol9jqVLdi0xOBjs+
         tsvAWd5MjMu5yolGjM80yBbetP65tsrRzJqQ246pfI/xv+ezJlOulReB4q//NtHJkIL+
         SEX+1w56Uq6n8rgJrdeUQlbv6Tk8JUufRYzreQdTZFtVlpX2dAGmPiq7ZLgBBWgz0Zyk
         zIAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928401; x=1797533201;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ldLyL5H19xAB6a18K2ZnNHsNWQHNm3OdEs0UBLuzoxQ=;
        b=BUJ0v3MQIa5wlBqUvaSoNhoNjP653KgP79VCSkNzK2b2wBHHvett8fhQibTtri3ZKd
         pdF2SunCCCbrjMCg3siDcEB07zUdR1YpeYqd/C0xsAH00pxAtVOrFm11SWKgJBbe+OBh
         h3V/Hy6tUH3GUhs9lxBD/zUA4OOkm40Seu6cqt2iTVGrchHUyNCj1c+jCKeSD2ZVnMx6
         D3Rock4XSZ8035dLli2AhTZvwEo/6R/3hHASGMyRhGLMBwbzEK31y34yh/3c9YUtn9OW
         Y3fAZbeQfM9ggNKGpAi1EORJYd2hKChUteXeo39M0iSNUHallrl7HyiFoIT7/+ORe/IK
         QBdQ==
X-Forwarded-Encrypted: i=1; AL+hErF6XsjUGZHrQVhzdS1S0gYMLoFvNxvtLdONvi80eS8xbXDleJNNISjUE+m3lG7bzeZno2IBFl4OnQeFCGU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8e44X67YINir4S51QtWyltmKHu2uFGcia5Bv9qnIWvsy6gUDa9
	66gspCAn71X4e/0sbkVpkvR/va8D0jhZwaFrkBn6UiPakjBQqpn/AhJ7trNjjL7UOqnFvhU0Cn6
	EXUqkQi84GTxh2lQJD6ffd7h+nakPlxhFOqoQPlsO/XIYkTHcdD2qk+SHKPCOVXmfB0w=
X-Gm-Gg: AZFdTZfNx+vo+DccSflo1BipsOOv4q9yIbodeFf33K7TItzQZjvPp6TvrnK5m1oy6kz
	f+LXYcM1l9myF0XJZdoWhJ0ihqEw2Nz4DVrCvxKt8Gvck37yoqLaifB9S1invpiBYfEuWBtmDOz
	IpySbZl+G24hYykDNp6ujwVWG228dqGy1gtfbBtLSs4z6RAMq4vMKjKqRiPxEAhO7oqgiiw+tsL
	6Us82xZB2LkTafWMLpozH1zaPTDZUDiJav6WjUQFQoAL3D5cE2tkEIJIcIZH1YzQAD8bxEaXqO2
	5oQXZ28ABfjy0/05xjWRajQh6tKozIzDJlzDANb7SVv8A7bbnxrfZj+uxZOH8rcHYXbgEPAjkKi
	hOGZj61pfcCddwiygqime2v0q3a4DyoyzJWBaZLQDpMQCi9NjbBAHQYOTZBLe5Vt3KIZdMB+tnA
	==
X-Received: by 2002:a05:7022:b194:20b0:1ab:aaf3:389d with SMTP id a92af1059eb24-1b614d05e4emr437160c88.1.1796928400923;
        Thu, 10 Dec 2026 10:46:40 -0800 (PST)
X-Received: by 2002:a05:7022:b194:20b0:1ab:aaf3:389d with SMTP id a92af1059eb24-1b614d05e4emr437122c88.1.1796928400142;
        Thu, 10 Dec 2026 10:46:40 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b615761ef3sm294712c88.11.2026.12.10.10.46.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:46:39 -0800 (PST)
Date: Thu, 10 Dec 2026 10:46:36 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland
 <samuel@sholland.org>,
        Philipp Zabel <p.zabel@pengutronix.de>, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
        stable@vger.kernel.org
Subject: Re: [PATCH v2 6/9] mailbox: sun6i-msgbox: Free IRQ before disabling
 clock on teardown
Message-ID: <20261210104636.00007e4e@oss.qualcomm.com>
In-Reply-To: <20261210142101.2525555-7-lee@kernel.org>
References: <20261210142101.2525555-1-lee@kernel.org>
	<20261210142101.2525555-7-lee@kernel.org>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1af391 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=waC51jCjZnUow5u_IrQA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: oipVK3xRKcnTFRaowbJ_o2w5vaDu-ojt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3NCBTYWx0ZWRfX2VX53SprL4/Z
 +awY7xZbd7fz5vysObzZ4PZkWQSdvB8CY84jZYEaixp18hKeRsmZs248K0ramBWOg8piEtu2nNu
 bjiiTaiB3HWSpabDfLo/nlFa1dJoScQr+bsX6iUCn+uGeCqxy4GiXT5JDbiLXt4GV5bPgDODQ/+
 ShCH+2lTkDY2xdYriJxc+Xq+BbGW/eGlEdZGounLG9znU50WFawAaxgYcVggn8B7hOI9nk1oP3H
 TNMnoNQ4WL0oXtYsxvoVHS8r+5WllC2lu9LK7KSozJgpA14kI2pwidRFTD8po4CrskY3Z+JCW05
 MTMJudfdOwwC6xqUigUdVN0ks11eKC4oB694vF6i73sEPDtqyHVkFexRVhpvm3B26oX4SRAuJr+
 bLtAP3rqXTJKNhyA+wLamD40sKkWGQ5NZqpLJJ6AMfQfk6zSUOUv1zizfNykXakr6nhYLqV/k7m
 kY+zXwSD/PAXerINxmQ==
X-Proofpoint-GUID: oipVK3xRKcnTFRaowbJ_o2w5vaDu-ojt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3NCBTYWx0ZWRfX3fE8G0bLSPuQ
 nx/gXz7Lrm8ottVfXZwsYHGiCvBUPpwSDN7CTjR9OydimtyR2Z4n5FUOPPpBmB9eoSXcNBBnzaf
 vqIKpdUYLZALjyB9VdlL1YhcCproyvU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100074

On Thu, 10 Dec 2026 14:20:28 +0000
Lee Jones <lee@kernel.org> wrote:

> sun6i_msgbox_probe() requests the interrupt using devm_request_irq()
> before initialising mbox->controller and mbox->lock, while
> sun6i_msgbox_remove() manually calls mbox_controller_unregister() and
> clk_disable_unprepare() before devres frees the IRQ.  An interrupt
> arriving during probe failure or device removal can access unclocked
> MMIO registers or freed controller data in sun6i_msgbox_irq().
> 
> Retrieve the IRQ via platform_get_irq() and register it with
> request_irq() after initialising mbox->controller and mbox->lock, then
> explicitly call free_irq() before disabling the clock in both the probe
> error path and sun6i_msgbox_remove().
> 
> Fixes: 25831c44b0b7 ("mailbox: sun6i-msgbox: Add a new mailbox driver")
> Closes: https://sashiko.dev/#/bug/linux-b10c9846-995f-40c3-a18c-97b9cb0d0611
> Cc: stable@vger.kernel.org
> Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
> Signed-off-by: Lee Jones <lee@kernel.org>

Dumb question from a drive by review... (waiting for an LLM :)

Is the mbox->clk used outside of probe and remove?  Doesn't look like
it and if so why not devm_clk_get_enabled() instead of manual enable.
Fairly sure that resolves the same ordering issue as what you have
here and is simpler.  An not particularly adventurous follow up
would also use devm_mbox_controller_register().

If not, this is fine.



> ---
> 
> v1 => v2:
>  - Collect Reviewed-by tag from Chen-Yu Tsai
>  drivers/mailbox/sun6i-msgbox.c | 22 +++++++++++++++-------
>  1 file changed, 15 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/mailbox/sun6i-msgbox.c b/drivers/mailbox/sun6i-msgbox.c
> index 1cbc4d478beb..4c5669035420 100644
> --- a/drivers/mailbox/sun6i-msgbox.c
> +++ b/drivers/mailbox/sun6i-msgbox.c
> @@ -12,7 +12,6 @@
>  #include <linux/mailbox_controller.h>
>  #include <linux/module.h>
>  #include <linux/of.h>
> -#include <linux/of_irq.h>
>  #include <linux/platform_device.h>
>  #include <linux/reset.h>
>  #include <linux/spinlock.h>
> @@ -48,6 +47,7 @@ struct sun6i_msgbox {
>  	struct clk *clk;
>  	spinlock_t lock;
>  	void __iomem *regs;
> +	int irq;
>  };
>  
>  static bool sun6i_msgbox_last_tx_done(struct mbox_chan *chan);
> @@ -255,11 +255,6 @@ static int sun6i_msgbox_probe(struct platform_device *pdev)
>  	/* Disable all IRQs for this end of the msgbox. */
>  	writel(0, mbox->regs + LOCAL_IRQ_EN_REG);
>  
> -	ret = devm_request_irq(dev, irq_of_parse_and_map(dev->of_node, 0),
> -			       sun6i_msgbox_irq, 0, dev_name(dev), mbox);
> -	if (ret)
> -		goto err_disable_unprepare;
> -
>  	mbox->controller.dev           = dev;
>  	mbox->controller.ops           = &sun6i_msgbox_chan_ops;
>  	mbox->controller.chans         = chans;
> @@ -271,14 +266,26 @@ static int sun6i_msgbox_probe(struct platform_device *pdev)
>  	spin_lock_init(&mbox->lock);
>  	platform_set_drvdata(pdev, mbox);
>  
> +	mbox->irq = platform_get_irq(pdev, 0);
> +	if (mbox->irq < 0) {
> +		ret = mbox->irq;
> +		goto err_disable_unprepare;
> +	}
> +
> +	ret = request_irq(mbox->irq, sun6i_msgbox_irq, 0, dev_name(dev), mbox);
> +	if (ret)
> +		goto err_disable_unprepare;
> +
>  	ret = mbox_controller_register(&mbox->controller);
>  	if (ret) {
>  		dev_err(dev, "Failed to register controller: %d\n", ret);
> -		goto err_disable_unprepare;
> +		goto err_free_irq;
>  	}
>  
>  	return 0;
>  
> +err_free_irq:
> +	free_irq(mbox->irq, mbox);
>  err_disable_unprepare:
>  	clk_disable_unprepare(mbox->clk);
>  
> @@ -290,6 +297,7 @@ static void sun6i_msgbox_remove(struct platform_device *pdev)
>  	struct sun6i_msgbox *mbox = platform_get_drvdata(pdev);
>  
>  	mbox_controller_unregister(&mbox->controller);
> +	free_irq(mbox->irq, mbox);
>  	/* See the comment in sun6i_msgbox_probe about the reset line. */
>  	clk_disable_unprepare(mbox->clk);
>  }

