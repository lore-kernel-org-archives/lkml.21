Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122551;
	b=SIDr8afvL2bi90dHHOVQAXikcGDvosOlI3hDES/3x0S9ohevt2w2pXI8iCyLp8UpkUMp
	 M2bwJlT5v3gWaojM5WtPM+ivq3ecWin3HKKhfcB+Gmej7l2Nih2w9s2Mismr5DzU8ZFKh
	 kHlmn+Th/Tlzutj1YPOHA6ZMbnMtvJdVFRi2NPSNb2qydTJqQ5nR4k2wv33KsZ5qBK8Xq
	 hmXnGvEgqC1dj9Eo5ZA8tsq1ZnJtLbMKoz5l91iFu8kyTJ+kFVN7ISdIpt0smbL/cL/US
	 KPCthif0KLaDgazQfVR2drWz8m1dZTxW56H5eW3fsv+cmPm3mDGG0E61kznUJr3WFRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122551;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kkB9dgfip7eYxvrefmBjvACuWIUdoYIt/qXF36Y+DH8=;
	b=z14mrTgBwY7kxvzuAxChseNDzpteF13xQ/rsoBKoUtzp8KKE/j83HPPR7J7BCWlL1qcx
	 vuL+A4luyV7pEkXroUphizchlQFFnPd5sDIen7DrskCA1iclRezSmeiAzY6O/ImZsvZOc
	 /W6ZSfF8j5eXfH+oFghytemWL5BVtNDCU3Y4kKSZ//xIb9TFX22DYrqLpP5o4TVtHcD9x
	 opG5JRz2/1itzW2x666iY1InvpCxjdDDopmIoQMQTC5ydAMZ6ZwujNfYl8vGQQGQdNGSI
	 EviZs27dDxA57eQEN8A3RHUHsuaKALI2IZ2Fic13Hx6FTb6qfQ9MPuaq5kopR/+0h0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bWGGnv4S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eWIhBbnS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0F50606A32A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:55:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0F50606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bWGGnv4S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eWIhBbnS
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQP1U1483872
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 10:55:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kkB9dgfip7eYxvrefmBjvACuWIUdoYIt/qXF36Y+DH8=; b=bWGGnv4S2MEHKzTL
	VPBBOFbxWrhPOT4VXa7rKirSwZy6T1abShhzMA8FufTpGVdg9BxFwxuvOcxl0x2X
	S4CplFpdf0AckaJ5VkTc9k2G5X+7nPxQzE9eBoGEb1ZdN3RYSI1WSSIzoQsmxRfv
	uSbAFvl7QZnPSC2JALjZa2QWGjy3BDNThlwCiLBY+DFlOWnej61GaJDDbvciPAWU
	Er0DlO9prc98CUJ5jfD2SO/1fudiMWcrR8jK/pFNrUfuyWujAS/ovyuuXRPL2lr6
	mv/wX/mM9+d+749PwxbRrZ7gy7yqF9ja0auyidbDhJkfj/Tg8YVcdbK8aaqCTPTW
	UdVUYQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4sf4j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:55:49 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f09a37f41dso85936495ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 02:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796122548; x=1796727348; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kkB9dgfip7eYxvrefmBjvACuWIUdoYIt/qXF36Y+DH8=;
        b=eWIhBbnSUC/DThGJajQoN5d4nhPd6MsgEFyUAQWLb8PQmuOAl/BYQ1M+7g2eR9NRM7
         CGuirOQ1spZ9FNiXQaDyZmnOPKsx4Vh33Kvz1AROm25V+RmdxgeI2BbVq69F7u+2Ollt
         C1hR2aeCSWRpOqCeWEDSEcQQqMtn6kg8w2bKKOzsfO7Oq9FadSviNNa3Go8+5bq30PeC
         /5Hd5bKQ/w9JSJOBantgt0MV3a/xGFh5loCersh9pJshwFZ7Z2fAmtRNaw4qWVmNexw/
         MkpEXv5kX4bVkQI/qiq/2DfG0mdwqN1hLRfBRp+0f6UT/lvbgyVpi3lfnmF5v306KLMY
         V3Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122548; x=1796727348;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kkB9dgfip7eYxvrefmBjvACuWIUdoYIt/qXF36Y+DH8=;
        b=DcwFrqXfjtv/GjNbD/EnB8L3vH/Q45IncUU+8THItwE1MLdqSWptyUkDKtZqqZdx76
         WFmQEkxfzNbfy9d7Edxvk/UVG/9xZjmtnVEe745VoVsitgVg55qgSy0NWZ0NTWwa2CzZ
         mNtZf9TaJL1ba04pq4zfhl1JWmYw6v+3vGqNhebRk0yT/+48Yhl/mUmM8DocbK/Js9cD
         AzPPOZSuQLmREkat6MWEf7M/xw9VVT2zfr7fp5mXKHONNfQGN2W0Qoufrd+Xzjw+MtkI
         9K18XZ5dbncbWMuvsZtJCYB355VYoTzU1TYDjzsGvazV74HKFecka8359c+tuQStfKju
         a6gA==
X-Forwarded-Encrypted: i=1; AL+hErGgaWKhyuX9DeFCZOIYHRtSgwCJsfUnVQhOgrxRu4lcEIOT1wDz8Ri+RxuT2RS6imE2O3jfbLXuQ/DJy8I=@vger.kernel.org
X-Gm-Message-State: APuU4Z/t7yAmTTbXE1Xq6i6h3ZBnwwIZLEH0W14+XyPrRDLCsAKxSuP7
	BpvwAnhLEpQIYIoEAmPbNiSinZajcfL/KmVAD537p5Y05GuQSlcJg0Qo3TAs9PNRtCm/AB7iLcy
	+elUBu83mZQR2lRqhmz+Eko5pvsQ899Uaa9S8EfTWzpZKJOApFOf/pcRWjFjQy3/yC+c=
X-Gm-Gg: AZFdTZetYIxAV5MqKJhJdJ6992xrDQeCadNHtWP0doloifXtmOPFE1FzvdUbIdvwJKN
	prl57mAPabpwOLadzN75V8o9pvIz0e+q1kZJ+U8SeulyYgPBtrAKWLDnIlUh+KulDp3xmIEwcii
	s+3oHuhTX9vh5VtVG5m8s0Ankn4BaUr3pHQVyODbSYFbSGxY8133j22mH9Ks254VkJ38kZoPSLu
	ZgB9aZC0shLAG/3NJljpjtsG7Yjse3+yeCmWbmddJk/DOgNC8zfwOcqsRUsIoYCgUwdOJZYJwnA
	RBOOeQcVceoL2e1zarNkuWEmQH0F0lh/qMox2ZUu0JVwjTrA//AJOlSrPlXZxPHYNNYyWuPzPc7
	b05dOY9MAjQeDGZ/rwuwybWXJbC5U1zTJjprdFry4I1AHd8MCdwe/hf4zcIdzhck0to7LT0LTrV
	I=
X-Received: by 2002:a17:90b:2d8a:b0:3ac:450b:164c with SMTP id 98e67ed59e1d1-3b41c96cde4mr40098536a91.47.1796122548320;
        Tue, 01 Dec 2026 02:55:48 -0800 (PST)
X-Received: by 2002:a17:90b:2d8a:b0:3ac:450b:164c with SMTP id 98e67ed59e1d1-3b41c96cde4mr40098517a91.47.1796122547741;
        Tue, 01 Dec 2026 02:55:47 -0800 (PST)
Received: from [10.218.21.189] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b2156c2sm26165333a91.0.2026.12.01.02.55.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 02:55:47 -0800 (PST)
Message-ID: <e6afc75e-c599-412f-890c-649049abcf32@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:25:41 +0530
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] ASoC: qcom: qdsp6: Fix audio after an ADSP restart
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Mohit Sharma <mohit.sharma@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130075333.43354-1-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
In-Reply-To: <20261130075333.43354-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MyBTYWx0ZWRfX3f3m7Auk6bm5
 /puvanw+hAvVmyIQi0rtFwxPoECWlRPcmUZkjw3mbtr3qmVotF1DEY/h/ni76nYMWVBlAvqF7vY
 XLA7JY2odnJZSVjhPOMCnAUGfiBRF0iiECGOubNLWnq8kD3VUiRQZVdZnV5XArQOb9N7d4iWFFX
 FrwzdjNq6wY60BpEW8th+rCDrvoiVlT/9uBBydLot+2dzRkFbM31DGA77r2T6Q9ENfTk+1pnzze
 QzL0jBDKLKq9dQmgN68JtVar959tl+xXg7VKN7ecKy/zzZH3nPWaRSz1biSXnUJiV0fT4yqSPbk
 3t2kJkvXkpDbRExBAlRiZIt85fZy2vBoDw0h6QgdrbGLtkI1p168J0KznxbRN/zQT0oxo8bty+9
 ZA1s58PDEMHubXNGRRuFgW+8DKuLXO7JJH9sp0Mi7JTgezriEyHwyQqbQE3CqFj5UAl3H1h1LyN
 MMCvqv6mGrJXw0Ttm6w==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0ea7b5 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=mxpobvlis9ebIKXxl0EA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MyBTYWx0ZWRfX+d3a/w4hyfy/
 ctlLzcn3Ci1Aiau6kjxjiPh4xArf7pkfp1JyGv4JEpRu155y+xusb0kXBLbqqrd7a+n6+WZaIZS
 pEA3XCky8nxDyWQ6k4D2fLORiN8EruE=
X-Proofpoint-GUID: PVdunyNKA1BjChsRHOH7mwxb-Usrmfvl
X-Proofpoint-ORIG-GUID: PVdunyNKA1BjChsRHOH7mwxb-Usrmfvl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010043



On 11/30/2026 1:23 PM, Shawn Guo wrote:
> On Qualcomm Nord, audio does not come back after an ADSP restart
> (echo stop/start > /sys/class/remoteproc/remoteproc0/state). There are
> two separate problems:
> 
>   - The sound card takes 5 seconds to come back. The q6apm GPR service
>     probes about 0.5 ms after remoteproc reports the DSP up, which is
>     too early for SPF. SPF drops the command without replying, and
>     apm_probe() waits out the 5 second command timeout before the card
>     can bind. If the card binds earlier than that, its shared memory map
>     times out and the card fails to come up.
> 
>   - Once the card is back, playback fails:
> 
>       pcm1681 0-004c: Failed to enable sck: -6
> 
>     The q6prm clock controller is a child of the q6prm GPR device, so it
>     is unregistered when the DSP stops. Its consumers stay bound, and
>     their clk handles are left pointing at clk_nodrv_ops. In addition,
>     the DSP forgets every clock request and vote when it stops, so
>     clocks that consumers held prepared across the restart are no
>     longer running.
> 
> Patch 1 polls SPF with a short per-command timeout before q6apm
> registers its component.
> 
> Patch 2 makes q6dsp-lpass-clocks track prepared clocks, and adds
> q6dsp_clock_dsp_down()/q6dsp_clock_dsp_up() so the DSP service driver
> can mark them lost and request them again. On its own, it does not
> change behaviour.
> 
> Patch 3 makes q6prm keep the clock controller device across DSP
> restarts, parented to the remoteproc platform device, and calls the
> new helpers from its probe and remove functions. No DT or binding
> changes are needed.

Hi Shawn

I have been working independently on the same clock-controller lifetime 
issue after an ADSP restart, and I took a slightly different approach.

In my case, the clock-controller device is still destroyed and 
recreated. During the new provider's probe(), before the provider is 
marked bound, I re-add the consumer links using device_link_add(..., 
DL_FLAG_AUTOPROBE_CONSUMER). The links are therefore dormant when 
probe() returns, and device_links_driver_bound() subsequently picks up 
the consumers for reprobe. I have validated this across repeated ADSP 
restart cycles on Kodiak & Glymur setups.

I saw your comment that you tried re-adding the device link but the 
consumer was not automatically reprobed. Do you remember where in the 
provider lifecycle you added the link? I'm wondering whether the 
difference is that mine is added from inside the provider's probe() 
before it returns.

below is my patch so you can compare the two approaches.

Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
---
  sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c | 53 ++++++++++++++++++++++
  1 file changed, 53 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c 
b/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
index 94d96130245e..3cafdfee4e7e 100644
--- a/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
+++ b/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
@@ -8,6 +8,7 @@
  #include <linux/device.h>
  #include <linux/platform_device.h>
  #include <linux/of.h>
+#include <linux/of_platform.h>
  #include <linux/slab.h>
  #include <dt-bindings/sound/qcom,q6dsp-lpass-ports.h>
  #include "q6dsp-lpass-clocks.h"
@@ -126,6 +127,55 @@ static struct clk_hw *q6dsp_of_clk_hw_get(struct 
of_phandle_args *clkspec,
  	return ERR_PTR(-ENOENT);
  }

+/*
+ * Recreate provider-owned clock links after an audio DSP restart. 
fw_devlink
+ * creates these links only for the provider instance seen during boot.
+ */
+static void q6dsp_link_consumers(struct platform_device *pdev)
+{
+	struct device_node *prov_np = pdev->dev.of_node;
+	struct device_node *cnp = NULL;
+
+	for_each_node_with_property(cnp, "clocks") {
+		struct device_link *link;
+		struct of_phandle_args args;
+		struct platform_device *cdev;
+		bool refs_this = false;
+		int i, n;
+
+		/* A disabled node is never populated as a device; skip it. */
+		if (!of_device_is_available(cnp))
+			continue;
+
+		n = of_count_phandle_with_args(cnp, "clocks", "#clock-cells");
+		for (i = 0; i < n; i++) {
+			if (of_parse_phandle_with_args(cnp, "clocks",
+						       "#clock-cells", i, &args))
+				continue;
+			if (args.np == prov_np)
+				refs_this = true;
+			of_node_put(args.np);
+			if (refs_this)
+				break;
+		}
+		if (!refs_this)
+			continue;
+
+		cdev = of_find_device_by_node(cnp);
+		if (!cdev)
+			continue;
+
+		/* Persistent managed link; probe ordering only, not runtime PM. */
+		link = device_link_add(&cdev->dev, &pdev->dev,
+				       DL_FLAG_AUTOPROBE_CONSUMER);
+		if (!link)
+			dev_warn(&pdev->dev, "failed to link clock consumer %s\n",
+				 dev_name(&cdev->dev));
+
+		put_device(&cdev->dev);	/* of_find_device_by_node() ref */
+	}
+}
+
  int q6dsp_clock_dev_probe(struct platform_device *pdev)
  {
  	struct q6dsp_cc *cc;
@@ -180,6 +230,9 @@ int q6dsp_clock_dev_probe(struct platform_device *pdev)

  	dev_set_drvdata(dev, cc);

+	/* Recreate links while they are still dormant for autoprobe. */
+	q6dsp_link_consumers(pdev);
+
  	return 0;
  }
  EXPORT_SYMBOL_GPL(q6dsp_clock_dev_probe);
-- 
2.43.0




> 
> Changes for v2:
> - Rebase on next-20261127
> - Patch 3: Explain in the commit message why correcting the fw_devlink
>    supplier of the clock consumers does not help (Srini)
> - Link to v1: https://lore.kernel.org/all/20261115032027.414953-1-shengchao.guo@oss.qualcomm.com/
> 
> Shawn Guo (3):
>    ASoC: qcom: q6apm: Wait for SPF to be ready before registering
>    ASoC: qcom: q6dsp-lpass-clocks: Restore clocks after a DSP restart
>    ASoC: qcom: q6prm: Keep the clock controller across DSP restarts
> 
>   sound/soc/qcom/Kconfig                    |   1 +
>   sound/soc/qcom/qdsp6/q6apm.c              |  50 +++++-
>   sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c | 147 ++++++++++++++---
>   sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.h |   2 +
>   sound/soc/qcom/qdsp6/q6prm.c              | 190 ++++++++++++++++++++--
>   5 files changed, 350 insertions(+), 40 deletions(-)
> 

