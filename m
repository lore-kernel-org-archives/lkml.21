Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350076;
	b=nXNuO4fTGcJCDuW94AEkHfMzS9GFVGcr3fS2Ma2aoKSwBt+C9DHeaO0GzFDfrBMkCXUX
	 bevH71Un2w6e8mKyNqmL0mpwB6PPLQi5cQJXTlnFwdZj8z/ecf/1yM/Ooy5DYP3HUbGZ4
	 nrPuHQRXV7GbLzhECBqhVP+xJENybcv3ej2HWqNlN55jd36F/i+whVXGQoMq5C6nohHJU
	 tlCRJmwRB0mH7prjGJDMHds8MAzRYCQfW6P/JE7496CI0GR94FBdNY3W/tEYg3YPU6+rS
	 9T2XRaC+3YOXUdn89Wk9UNUI/gqbB8iQE9+6bkQ6NXVsP4PYqvS0XASRJlYGOfI+ODw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350076;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jyy9NObLGNr7kPLSRNH+PrKl/9cHCAHV+ktk5GZz3y8=;
	b=G/TI5V6QNFaD/6A2LBaRlqhwpIex+b5a1hYgrzsFynAY8U4YKVU38GpxNx63CrJJ5Z4D
	 bhjNfyJX8WplLp6F2G0GSZqtCzri47dtGXA+pQDxFwyL3/TdMeF2Y728wAaCaCR4qKrAV
	 GxQJH9f/JKAiaHv/1SULcL2QrTf+fnxy6o3l1j6PYC188KffrIvW0cZg2PDp89vyCr0du
	 ltxnfVivnlabjVkJTRPQTrozXfw0w0XoEpGVDj9jpedF++ddTie1lkpwiHuKlay8Id5Lq
	 BFRrZF8n3WUZB2JBVw/eLcEatiuWnEAy6yajEYge2pxJm+JnQwwGq9NmFBrZ8VbtZ2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F829ocWN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aLq9PJJl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E997606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E997606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F829ocWN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aLq9PJJl
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1ttA3493819
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:54:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jyy9NObLGNr7kPLSRNH+PrKl/9cHCAHV+ktk5GZz3y8=; b=F829ocWNVTEe1jqS
	9HJPAKQXPqzNER4/fODVwsaEwXEjbqSmEvEYX/+dKV4CcI93rpn8FqJ5MqhSfX9b
	1fi5hdyXyROdNc0DEfoaCnNaaK3CFBA4zcAuBbWPgadcv0QznfUn6yF1DnidXzMv
	kfYA1nw0o/ebB95q+kkPqtkQ1B4UQ/vy5e/9ckp/3sTfihmI5bIjnXv5wanvpovZ
	buKEZJqMVfuGG73JCXBX2hrMAqaIc6gjFNU/srEE93moL79jawLrR2jTiw0oc2I5
	mlThwzi9Mvhr/6htl4JaQKvfGYvY95aY02HwBcnNFDJl/VUafzl/ydg96izadfTh
	0qV1pQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjab8w6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:54:34 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53639e47be2so13228271cf.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797350074; x=1797954874; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jyy9NObLGNr7kPLSRNH+PrKl/9cHCAHV+ktk5GZz3y8=;
        b=aLq9PJJlGY4li6qviDHPN8zJk1yAzdZf2WpavonZsI0EuQ2SGxGBa0atYLQBrgVrEv
         w/sppcF15wVKmwc6Gy6UAMLuLoXunbCKF+/M4bAmwLcVTCDz7newGnTiuCr+aNnfx0Cy
         pU+PtfITlvBgjYwrzVKIBIzlldo9HFR6IjxYzUcyNrInzjSHlCj21FECTof+6qgAKAkU
         l/Dpt5GpKjbKY4M8jR+V9AIv2MEEnpAvIFa4hlNZz9SeeZ7vL5OIgUaqkZBevB0NjIF/
         rAZ7jholjuCYXU5lcU45DniddzZCnaBtdJR9KwDIwHKkAcZdhpiy79Ea79acl4c4d7rv
         rhcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350074; x=1797954874;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jyy9NObLGNr7kPLSRNH+PrKl/9cHCAHV+ktk5GZz3y8=;
        b=DdvkR8eY6dND99vyUJzp3qsAuC2qz1/MxSiQFeJio7d91JxAtt5aFukoCTy6YiOs0+
         397DmRK+GiyUe+6hODPbK+nZdpXyBX1rWo0T2GyIrtGC9FSEaPbTPvtpFpASN9Czz8/G
         cvu+aGS6Z6n5gx8Ba2hKTBSuw2yp/LfQw5eQqKbMTEDZRWSuBp7eIIWIsoCyEOx0IWy/
         336vohE/S+anvp77rw0pJMvGavT3ARwDsHSy9jaoadUvLeBmsI2dRaGFlC/0CRJm7Yos
         A593DPeAqUQXm++N3Z0DwAPqj0K/SimARONYrXx12l4CME/4vjUpLZviOi5aHB8vzCYD
         DgEQ==
X-Forwarded-Encrypted: i=1; AL+hErF3jFztq4I+HG5MHT7HIWOVPx/03iVsPmUeXzCZ73mKxDxHlCLxGg+BdbXQWXo8lLmfPzavUZyiV9J1gRw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3ZeHVSqGXw1wYCqswwKjZP/gqOQBQk9ZFOj2cOOlBbJ3kNftL
	schq9IPa1OjXWtgZ4MomX0J04Z9Bhj6vSsNML3kN55kkObNSwZS9Rcdt4zUjb9N6ov1yWfEBmGl
	+YQScLFPv9zLCwRbyxUq5AKP93mVoqfBepOuvtioqNhDdLm+OMf/Y36TrSHc9psT915I=
X-Gm-Gg: AZFdTZcBJvaPRnsAyTqJqBc9S9aLBz/yw34jx5CWcy+EqeMAoJdBpygrFfGh326X1pP
	V8dQEqs8T/jn76f7tZMKxDEDM8PYiCdrcdROq8CMMHfNd6yt+chcUdlPXkHFNCTx4Yi9RSHncM2
	FUL1hBuYHLuPRwSOt6F7iy2wkvEAinRGDIpdG90khsHHvoweveYdNHmwVnS7+tVBERW1rWtLADG
	7lB6qAko8Y7Mz0j2MzaT4sAFv7pxSWmZdQEy2038hcEZRN/Dp72l0dzzN3YjSHHlPFkF2E5nHaM
	iEHjjVaEfq3DjG4fNJsog4v7MCL4sIQwqEQ32dxOL6Ggzs+W+kfcmyKnUBzipHqFEmsnTs7xgt6
	cH3Ih16Nw5Dm/7KLXZwKtczPqpwlHZbt+o/qSbb/NNoETxoyJBaj4miJUklxWh+29q3+NZLKZYa
	d4Gd8o6HSWMYu96Qr4CEVi7qjDZSk/qRl9lgS8trORBUaJS8uoqSto/PFDTewn3+YdwdS/QraW
X-Received: by 2002:a05:622a:7b8a:b0:560:2e2e:fd9a with SMTP id d75a77b69052e-5602e2efe48mr42336571cf.49.1797350073801;
        Tue, 15 Dec 2026 07:54:33 -0800 (PST)
X-Received: by 2002:a05:622a:7b8a:b0:560:2e2e:fd9a with SMTP id d75a77b69052e-5602e2efe48mr42335851cf.49.1797350073107;
        Tue, 15 Dec 2026 07:54:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043d4e3sm556400e87.75.2026.12.15.07.54.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:54:32 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Bryan O'Donoghue <bod@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Jordan Crouse <jordan@cosmicpenguin.net>, linux-media@vger.kernel.org,
        Nicolas Dufresne <nicolas.dufresne@collabora.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Robert Mader <robert.mader@collabora.com>,
        Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: (subset) [PATCH v2 0/8] drm/msm, media: define the UBWC buffer layout
Date: Tue, 15 Dec 2026 17:54:29 +0200
Message-ID: <179735004975.27374.15240727808991324667.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261106-ubwc-format-docs-v2-0-82949f88f030@oss.qualcomm.com>
References: <20261106-ubwc-format-docs-v2-0-82949f88f030@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfXz60VEtx4045H
 rgO26xk+1C0E5lT06Z1ADcwCr8W6f/877g5hntcHqajaV1uP4yZ0yEBeXY3m17RKiCHdr/7iK26
 HT+HHZcEXJIOYaxqwqYHO2HIwTW7zpw=
X-Proofpoint-GUID: SE8TCRaI-W59XaqSp6WvcMQyCzSRWkDH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfXzdMkNKKFPCgg
 1RHVv+qpNAMQ5uyq0KZ2zVnlwIY6k309W1rP15PFIrJST+Oyh6ccy9WckwjOWtGfmWDGyy7yd7n
 2BrE7D7C5MAPJ1wMp4rz4sdmiwpxWvTzpiV4+LQN3+hFmS52gCrq4vFGlCy6QInohAAlTMiC21U
 bCG6Wddr4q0m2btito2v8du7SAB8ywrdfQTaVDOiF2E1G4ygMR3XAJ24V7soC/C6nB04rjV1sBh
 OW3X/YtzP9DmNzznA6jr6GBvS4xPAp0CdGteMBDUh5dbeui/KoCWg3uX8DpReA/DJfhUAi3xh1R
 MgiOZuyRyoraZXLKxIWw7m2NgqFiTvrbIwGT+2VyTBzWxubCXS9TjiyLA0oWEmKtOHeC/N8CxhS
 FPPFFPoVuvpoVUgcscP/OLrIpFrYCw==
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b2162ba cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=0ZTk9OPTGWwGhhKpy7gA:9
 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: SE8TCRaI-W59XaqSp6WvcMQyCzSRWkDH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0 suspectscore=0
 bulkscore=0 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150063

On Fri, 06 Nov 2026 15:44:06 +0200, Dmitry Baryshkov wrote:
> The layout of UBWC buffers (DRM_FORMAT_MOD_QCOM_COMPRESSED, V4L2 QC08C
> and QC10C) has never been written down. The V4L2 formats are documented
> as opaque with four or eight planes, the DRM modifier as "macrotiles".
> In practice the video decoders, the GPU and the display controller
> exchange these buffers, so each side has to reverse-engineer the layout
> from the other drivers. Nicolas Dufresne asked for a contract to know
> what the V4L2 plugins have to compute when passing decoded frames to
> DRM.
> 
> [...]

Applied to drm-misc-next, thanks!

[5/8] drm/fourcc: describe the Qualcomm UBWC layout
      commit: 6362d9ef102b9333a5089f4ce2df928318817ad3

Best regards,
-- 
With best wishes
Dmitry

