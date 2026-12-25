Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798222639;
	b=HlhdrDQG4fNiQiCdfNNgLOMgQNxkwDBxJuEycv/pcmk0inA/lDWi/gQuDKRLnrqi0YEM
	 Cr3UEbszrVboPh0fic4/pzQ5CW3jGa6/0uKE5pGaHOM1g33GfDBcpB2p5fww0P8Iquf2D
	 MM/Tkq55kyQl+ERRNP+6mQl3m5AKlTAKkKirJNMITr6sb38v0zSdwyFnLPbWw90niIf38
	 kj06eyClIk1kRg6IH9aog1K2y8cUejNIQdJtbKnhn8JtPyQq3a1KsHQLfs2u7JsAeWDHA
	 dsVNX/hjW9D5IE5vGhJ8HoUoZvwrbMNcLLvpu6LesRjrorhHvjbuYaulWfS5HJKBAqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798222639;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fpdU6S6PJOEkYJGlSH9laCbOvYCWOt16RLRxlhAY3FI=;
	b=x2xcLqPaeHHpJKmfD2IoI81NMSh0CLLQETWvzEhc/o1Di647X/iNAt8lhEXZqeRcj2Yo
	 TELAaJrayWfwHXxopSs3gqYz4l/3VAYljphcx43fwnERQHIwGH9FjKRJZJzErr6zpHk09
	 yQ9SGvoGQ5T7K2V5sxldCEl/IxvJZdZ9qmnBZqfrPVAyJD9q57xnqy5dSjYLhMjDQ6//a
	 Kqh/syeGJ87jJLTk8mqlH3sxeQ9Qi6aFUoGK+7LAOoEuvaZQHvbw0kltXiAcs1JoyTNSA
	 rI54PtokB3WpGCQ1buYEXIyZj7bIkqK1qnYABYZLhxIUDlGUAFDyuHzfcvcn3cFEdBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bUXGkbjk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aGwEGPI9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A800D606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 18:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A800D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bUXGkbjk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aGwEGPI9
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG1Lsl2519315
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 18:17:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=fpdU6S6PJOEkYJGlSH9laCbO
	vYCWOt16RLRxlhAY3FI=; b=bUXGkbjk9e6GxZZPD7jncb+i61poekiUWnhokTD/
	jo/Z8E3mFVK10h4HiUkTVjTmZ2ZhOZ2BQ0nR/8nq5CI/x4u0Ml3UoExxs0FmcvAt
	IuWaWnb1aNqRUYXk3d5CrMWdzrt00Tsms/jjwS1bcNYieeN8ncUGYVQNWOeY6tJd
	XWReUwAHyNwkHwPJCpXHXsELD+0GOksiTa1A1IKJdWlSjPf7CFxOde8eX6EPPPRQ
	JglVPEAvSVELY50fzVVKKlKIQpMTFBVVowToGkOkx0CEE9YbRLnnyIItOrWurkGS
	o0YtUhz9MWPChQw5CGPBySv+ESw8ti64s69JJShsc1jemg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3v1aha-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 18:17:17 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b0b5cdadfso833372885a.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 10:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798222637; x=1798827437; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fpdU6S6PJOEkYJGlSH9laCbOvYCWOt16RLRxlhAY3FI=;
        b=aGwEGPI97c9w8jdBG1g3cbyK/J3gnW2af5tU7gpfoMTKfpGdQ7+jG8iom6jG9EO2EW
         2OgvmGOdYRxbIgJ47pJ9dPZXpl0S8RzCSxdsWRge0Bbx37LVq8j9tQk+L2jcghkRwbGT
         L6ol8ubP5wLb8DxZu1ORALGz1BmdJeTSab8ux641nONDwgTYSZCakkiRdWxoSybMdVwg
         WzQ7ehuMwI0n+EecRYD6G+rgjTrhasfzuubw/cp0T5avM+CGtrlQxwINjnNjjxUxlsgW
         hLqOnGpO35oMxgQcNLhNwe9xWwZZTx3QZwHAyXauhsQATT87mCZdoKqrVrK9XXxoQy6g
         TMCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798222637; x=1798827437;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fpdU6S6PJOEkYJGlSH9laCbOvYCWOt16RLRxlhAY3FI=;
        b=pxtDFwdG0KtUOdoIeda48zeUkfwO6n/GJExSI/Bij2hdCD+weqx5yDhELSFc/tHuL5
         igXUFTppgj2yp3PEAZK7aOKa9uuSf5uWVP/uTnFFw5FcyYhqtogAsX0eN2K6dqLIvI+k
         XuDZuNq00hF92pvXxsVK/WMonGGmGMyk8/oFQTTBLLkMwDFI1UtllQR4aq5B6ch6viRs
         v/DrgiJtGHvNms9n/wEV5IKzOs+T93hD6rBhWOdI5QY3F/sPbJWQnLNKQRNIMaSE2f1a
         tejEY0/0USNvUiJWR/TIGLIEQayPqTC/tDnEdMMBLPxrA6fEaMT9ZIIDoDIkgnjX/yZ0
         CVqQ==
X-Forwarded-Encrypted: i=1; AL+hErEHjh02WEGz0oB05xTB3NrqqSQ3le4395NcbYqNyHYfMtzoKOc/uCxEjUXnCQ+AGsmLclPoVyG4GZyyfxo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+t3IkpTFqAxj/3IDCCbtChb25yKCODIbi96d/MouaVT/h9cWz
	IyRsaLoMUMZeb4hTPky1X3PEf4iZ/xWjQrw4KZs50ZVOG5JddH+3ib8hKZKVmQEA37FKcFptZ7J
	nXW6hLVrCJ3l6ExZ+LOCotFEDTA9nFYaACHvbiADr9dsUMEtLiiTfXr2h1sRKs8jvddM=
X-Gm-Gg: AZFdTZfbirbCN/iaHLUOF0cNZOAe2v05hzO1wvnoriTMDTVB5Glpx9EWqJfDszXZpB9
	A9SOc/GWbDIPYL93wpsaNUGiS+9FbEjktA9plyCg/UEc3TI1xdy/CkSLxz6n8GPMy8lPEDu046G
	xT0P5cuBJch31huqTcgabgy1o/MQbrYFLXCuUAJfhM/oNx0GfyDunojTOIFKb6251b4wA2hAaC0
	xNCmGsCDwZ/NARqm6abX58liEjPhsLwvG1UvqAwzvcItMLBM03no6m3boad9cq9Uy9cxnkaJ3PX
	IMH+NERDi0EoYmvsIcgu2mn3069+jQ/qUFJIGOKPVehoFZTE082/xqBtX/g3BvGiepISZQdXtJP
	VoVwAwVc9tjlLzsKKLQd1NYaa6ye6NI9haKANNfzImoHtKiEsFeRL9xfS6Bbe6eaAOtS0Uruh5q
	1+v6K8K+AzOrSNd+4S3fkxQVb3NB4q9kV1ziJWtxDuBO2PsVYQguoxv/r0Bl9rU+UcCuturtqr
X-Received: by 2002:a05:620a:29c8:b0:954:e801:d441 with SMTP id af79cd13be357-955a32ce4f5mr2343812585a.44.1798222636895;
        Fri, 25 Dec 2026 10:17:16 -0800 (PST)
X-Received: by 2002:a05:620a:29c8:b0:954:e801:d441 with SMTP id af79cd13be357-955a32ce4f5mr2343810185a.44.1798222636480;
        Fri, 25 Dec 2026 10:17:16 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5af6b5226sm1930836e87.4.2026.12.25.10.17.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:17:14 -0800 (PST)
Date: Fri, 25 Dec 2026 20:17:12 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
Subject: Re: [PATCH v16 58/70] arm64: dts: qcom: apq8096sg-db820c: raise the
 GPU rail limit
Message-ID: <wlxorady6gxruwvfnbxw4qosoyuaphnjbyaprl5gtxskgsfazh@gfwiiorcj37b>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
 <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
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
In-Reply-To: <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfX/ssmfW7rjZ+8
 s3HU4jS8zKSpWc+rJNXhBTulK4ppZLWnc8maF3RH44w558Xo6lMDocFtMuN3DTpPDt+8TbrbD1E
 0DzMRexQ3CBplv6tLsauuvXLhHbjHdE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfX+oLJRAFUhQxC
 LZZNqJZWISPhMS3A22pY5+K6XzTgv33FCagJi7Qta91ylvAMQvZhCTWJG2EAW2XDqtn5QLWya14
 aRKlCEgcP4Jay3YT41Tkz15DQkmxqSwLL83IFdsESrhF4jj9xY7PBQlp8ndLvpBxQT9OlHWBOwm
 7Ke6mQSRiNPgjhu7VfaZTEHMdbI7f38oqVJm3H7CSM6EoymyqCMuV/Nn5F5usJXhjKpO6hmD4LG
 yZAabRV0IyaB7NBlysZM6QSwA7JZOzCeNGWh1Eo+sKX2hSB8fKJJM71FXrIFLx6sbkgdVk2uDV0
 Q99AQvBsMATzJHnAukmTf3BlyS8QqIdLHN4e/IEXxuRN/VXDtHER3agtYyX/UZH1cJ3Q6LBTOPj
 ET6+XochuO8IBXF3Mljq6HBKf1VSXNS94UeycJXkcUh6oYOV1rTDs1owuo9sXn82ToccNqm4bmz
 4Ukn8lgNVeoASWTQgAQ==
X-Proofpoint-ORIG-GUID: sQhpKS7IBtJ6EbY_iIeugjx6Sob3lIoM
X-Authority-Analysis: v=2.4 cv=Ho3jiETS c=1 sm=1 tr=0 ts=6b2eb32d cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=XvO8aFJbgqLWlLhfcPgA:9 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: sQhpKS7IBtJ6EbY_iIeugjx6Sob3lIoM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 bulkscore=0 suspectscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250072

On Mon, Dec 21, 2026 at 10:21:07AM +0100, Konrad Dybcio wrote:
> On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> > From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > 
> > The SG variant inherits the 1015 mV VDD_GFX limit of the APQ8096 board,
> > but the MSM8996 Pro GPU is characterized up to 1065 mV for its 652.8 MHz
> > corner, the limit the vendor DT uses for that SoC. Once the GFX CPR
> > scales the rail, the top corner can ask for more than the regulator
> > allows.
> > 
> > Raise the limit to 1065 mV, as the Xiaomi MSM8996 Pro boards already do.
> > 
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> 
> This belongs in pro.dtsi instead

SG is another name for pro. I'll check if it should be squashed.

-- 
With best wishes
Dmitry
