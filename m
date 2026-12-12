Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117474;
	b=0T03uZdx4AYSTsIBv9QbiIvASdN3vAa01b837Qzyr4b/o8E2vjxF46s0NUkO/Lt8T243
	 7vYOjBAAnzrjGqgSCZK9PaHXpQL+1W4OuPtSnQlPxlKaEarzJ0K6ZocgkV8kCGyofRFrY
	 YkijaCyqkP8yZmHHier6D2s2qUi4j4+1XOha22ZzCrRezXYO5+WqjoYdclb9f3zOAfI/Y
	 fqfFMx4ixa1hJZcjH6gH1BUYtgnLCkYlZWSshpJBwdFYQruYVPTHkCnnGUzpfg3wx95cE
	 xA2qyEQZP9jSnmNPVxiXEt4fcucjsetK1TqMZs2re9pHQ7BMLCGV8n9aKoexeo0lT/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117474;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dZr4G2AZt0QlYs7ohPrjNHLV4tbc6BZspCycqHJHisI=;
	b=YaFYPZYhxtaXqWYIgEErb7cV3Dq+5oJYPpvkNriWXPMFlRlPFbt8ITfdNBKF+GDNBcA0
	 b0Osw5ltU/pQbGZnDlMUi3L79TmkpdMDR5gRKf5V3w+RnT3qFpoE0IQMkEUxRTU2RdTUx
	 3yrLYpU83LPElnEEoCXMFYmCWngfEUdd+CZZu4qjj3KTJevPNZgj5ElWZeEgXUOkiKgC3
	 BPHIbaBrSvdZi5BWXNXJD3uGEOGhcfkmwc/G3JePkU8ftzdnjdQRVIoLZigk+hSqkCR8g
	 Py35YdFjByU7jDEnJjf+YL2IZRepdaTKkWwxBGqaLPgfY1WQ3W9UZ9fW3RqYzixSgzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JFpYjcze;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MZVFSJz7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E157E606A68F
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:17:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E157E606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JFpYjcze;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MZVFSJz7
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaGfP3859545
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:17:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dZr4G2AZt0QlYs7ohPrjNHLV4tbc6BZspCycqHJHisI=; b=JFpYjczeyZz/DOkU
	K5bJZCgdMmgs4hYCxbvQDq3Fz9PUo8zr++ZIvdojV7iHAKxCR414Cc6TV21VgvHt
	EPQmWGnKkPWGy35exudIaB6mf3FzvzSgEVeC+6tSnOmCWH6Fnmq105g4w3OHcKal
	ck98JW7Ps2J8uKzOK6xqgTg2hbfY1jLFWraw5dxbVqL2uowx+wefPsibKvmTQcuM
	KYJPw45UspxOluOq36fw090fD7vWXq7lAzrymNoachIouMmYGjDPLV5Xunf5Op8g
	hhyuq4gYUQ1NftUmOMVDvQh0Nls+UbIz16qVn8wbQjfdXNPKpEBS9GdZfKBFHxr8
	01dknw==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygd9kf3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:17:52 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92109408212so39305356d6.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:17:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117472; x=1797722272; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dZr4G2AZt0QlYs7ohPrjNHLV4tbc6BZspCycqHJHisI=;
        b=MZVFSJz7ywHZENAXqRRq2eFvmUulavUxFUEW7hp50DmWLQEDuB9kjnwYY8SWUSL68Y
         lQaFsj4e/fWdFdU8QaylIj7641jpRbOBMU9ekgpEBYESXgyP7lcstmjhBx+Bmt/QlNNu
         l4ji/p/e7+iF6joW/jOVAOwADL90SPj69aTB4ye1MOaeu2m15E9ST7kNxB98KtySxO+j
         WhTgzau3IRyE9RJstbu38EKWWCIL1uQsBZTKx/1jtciUD7tyOgnjUTTqvO2px7QwvzUT
         fviqS78nhQxVMMw6Ru6Llr3zGG3xihivahOAKbcYdHqxeLYxpdm0bIvqEhqlM2ZDIF0s
         7JoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117472; x=1797722272;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dZr4G2AZt0QlYs7ohPrjNHLV4tbc6BZspCycqHJHisI=;
        b=u0YofexzH+ogVq/UuIHH104Z573BAIRDbh5cpF0uRrAnp3iQKhQj13SZ8M1iGKWmG8
         G1ixItxrWltcj3jgtMMMqfRyVr4El9l5rLCMrz3KGmFAsO7v41Kb1ECBAA6thgMCVQBK
         57WJ3ACVp1XQ/OjYsgee2HwzXZhmbU6RoqBZdJGt7AP+KCUJqBRAxKj57gipWH08b+3l
         2l7julHAKqvzW6X3jG8PRK9j6EcTKUb+4Pwx9gIpYBr13fTKDZMuR0zF/cTo/IAqjc14
         rGjwzm/tQvxd6GIZJl4YPS1rW3CS44VbcdEvcvO3R51JhKk8BTsnXcUAxpCBTlVFnQW0
         v0bg==
X-Forwarded-Encrypted: i=1; AL+hErHo+cWggsv79q76UCAeBpp+99FDCJvAfRXFOZz2ltHm8fr/OlCI8yjajPkMsEh/P6TX4dCMBX7IghOUeG8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hxwkPb2Sildz+RSyJ+9lRAI5g79LWxAplyZblRwxLJavCpOYO
	XQp+gKTORL5JeLoJfKXiZKfGTtFohz0hkfWHK2aG7PBY/uVHFBcgl9CO8cnAH991Wg90q/tAWfX
	wYRiSXT2PgPhv38grP6286pZljFCLoc9SecsjE/IpaIj03Fp7EKuoAueBNVu3kLWTReE=
X-Gm-Gg: AZFdTZdZmjIicEOYKVWk6i1MHrOhskuperB12Y/WnZi963eU1M104FQ8ed5RrUdddG0
	nC++/hPIM/Qn/IaMvMXUCWFDosmrs87Eds2KgRsFvSKZs03EhBHf/YxGJPGD7QYFFrSmvkYCKu7
	+080Snt0H/3IyKX52N/Y6f/EFgI11tTc0YTheRNWIjBRHaDh+O7ty3+noyRaCjYnHNn6S3TsuGD
	ULO3Uoa8OGc4zPh/hdxa/jJ7oDhG8qWTQpr/z0EoTXd3JmcnKSP6o+uezi/+43Gmq4PMOh3H6ug
	h6KSxu6LOjpr1A+eC7a+VXR7HPFzECsECGzCe7r9YK8KcOXSPbVZKgrCNjG3g/nrK9bc+Vaut9J
	9vKKKTDvZWgypA5xRrIXUURh2mqtZMcZqgX2GNLSs+3g03SPkm40080NXqHXBN1Q0/lAX7MeQVR
	3+aq4kj1xpVOjpZgzMUSJCnK2XHmIxCx1pIDnzsXXZ5qtxbJCF0gXU0eYWU9peHQ==
X-Received: by 2002:ac8:59c4:0:b0:53f:8b6e:5380 with SMTP id d75a77b69052e-55ea9dcbbe7mr46060611cf.62.1797117472248;
        Sat, 12 Dec 2026 15:17:52 -0800 (PST)
X-Received: by 2002:ac8:59c4:0:b0:53f:8b6e:5380 with SMTP id d75a77b69052e-55ea9dcbbe7mr46060101cf.62.1797117471729;
        Sat, 12 Dec 2026 15:17:51 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:17:50 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: linux-arm-msm@vger.kernel.org,
        Jean-Francois Bobier <jean-francois.bobier@laposte.net>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Xilin Wu <sophon@radxa.com>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Saim Shujah <saimzst@gmail.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Geert Uytterhoeven <geert+renesas@glider.be>,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] drm/msm/dp: fix dead link-training fallback on Type-C boards
Date: Sun, 13 Dec 2026 01:17:31 +0200
Message-ID: <179711279328.3092400.8749445110410623209.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261005131432.22840-1-jean-francois.bobier@laposte.net>
References: <20261005131432.22840-1-jean-francois.bobier@laposte.net>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX/ewK8wLCkm5i
 4Z5nZFAf8YgG+TcFx7+f0ZOwS1rTGFY9RndoVzUZ+xT4qR8DoXKwgIo1DOIM0kPo5BExp5CJx98
 mBeO2ajmc/Jp1cQo9iorAdEa4csGhOKI0p//Yl2omX6YrAKK2u3FeM+PC67e+xxso5Qddzevvej
 /Z7Y6/CE+8l/049PcBa7Kr1YBBcqktCbh3NuPoPSbMXxzFazVaF1SzVKhlF9YiUUYA/tKAHzAIs
 HzhsNEJ4VWH5IW5fwZ9giVKthOoz9/EScCyu5DCUok6F8bk7FUC32fSG95+yBscKhUM6AHHQJlr
 ZmlJ4bDjGJbvYMNoMNSSinjdBTkCQUlZRMLnfg/NPC1pzO6GCpio5i6bxTKfxOScxoT5xTmRRYi
 Hl13q9tZ2N29Dwgpd+L4DnL0upmKfLlFRmM7kD5nBNi7aCbdLbuH6lrxePZIhZxaNcxNnSgQJZf
 f+WFUVypjt2WcppbhdQ==
X-Proofpoint-ORIG-GUID: 98Mf8t4qZt2y5PxkQVjs_mS5Lc4w0K2K
X-Proofpoint-GUID: 98Mf8t4qZt2y5PxkQVjs_mS5Lc4w0K2K
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1dd620 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=e5mUnYsNAAAA:8
 a=ACWI2y4SnR8zVu6jafIA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX4DEgxpbPw1nd
 EhJsQ5arjeO+JpWwTA0ltntYC57HQUf+aIIiBHqgBEfts3hJq5I3RDskGN1fdKRmaqFE4ZqHB4U
 heR4k5iv67ys0B460BZ6SvdyjHgzFN0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Mon, 05 Oct 2026 15:14:29 +0200, Jean-Francois Bobier wrote:
> These three patches come out of bringing up external DisplayPort over
> USB-C on a OnePlus 8T (SM8250, msm DP driver). They are not
> device-specific: all three are bugs in code paths that run on every
> Type-C DP board using this driver, which today includes the Snapdragon
> X Elite (x1e80100) laptops as well as phones.
> 
> Patch 1 matters most. The link-training rate/lane fallback in
> msm_dp_ctrl_setup_main_link() is dead code on every Type-C board, because
> its liveness check reads the DP controller's own HPD register, which
> never reflects a real signal when HPD arrives out of band through a
> drm_dp_hpd_bridge -- which is how every Type-C port gets its HPD. It is
> latent: fallback only runs when training fails at full rate, so a good
> cable never exercises it. Found with a cable whose lanes 2 and 3 never
> achieve clock recovery at any rate.
> 
> [...]

Applied to msm-next, thanks!

[1/3] drm/msm/dp: don't gate link-training fallback on the controller's HPD block
      https://gitlab.freedesktop.org/lumag/msm/-/commit/1356a1657bf6
[2/3] drm/msm/dp: don't log an expected link-training fallback as errors
      https://gitlab.freedesktop.org/lumag/msm/-/commit/ba77f0680ee1
[3/3] drm/msm/dp: validate modes against the trained link, not the sink's claim
      https://gitlab.freedesktop.org/lumag/msm/-/commit/d0fa875da621

Best regards,
-- 
With best wishes
Dmitry


