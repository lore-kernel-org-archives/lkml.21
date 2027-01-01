Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.31.198.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798839687;
	b=AOv6e+zhROe8abiQ4ygVCjjtzHIosiA3ELuB0fjUtb993GxTEtx/ZWMgCzOo7AIaCuW+
	 qLd+mIGL0uSYRg3VEc2O22SDjnlIcJuPgQ59OGoNakUW5HW1i6KOf5izSuqxxQhidV6p2
	 ggV5+9irv35+A1YfYspYmny6HFcrtK74oivmwosYykJgcAWIxaKWXtPaAhcaNhYbOR9/N
	 qAtXrpraNx28m4VKcCxFR1RqiILnDvWlQ4wCu0ZMNH1gOGqZ/pAAXm2i9lq8RdNdSzO2R
	 YfYKbVYFQZDTvuM39RmraMCnKguUS648kpYUbPXoxJY4cu1H5Qz6aw7gYRxuvyvUrpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798839687;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=rc8P4rJXkxcF7eqphuUHCb6IClh2TkBmMvPsGYL6cd0=;
	b=h3VG0mCfSPC0RvMv1cM8yg/1kAKhUshzljRsKTzkBOXV5MtpSnDSAQA3RrZQ5rdkjbGU
	 Qi6IKW6F1C1jMZMpgKQy567mJFXh2CK/e84msPXddA9MC6vmnOJYUPXsyR3wE5cuVAAuu
	 7UNVmcYC+Cgy158MzrcCGlWBKhlRmHlr9rY1GoqKYS1ACj9TAyb4p82H5IGQRVUC8MnKK
	 cGlEmbFDv1Yolj5+vQ1QJ7QwihoJi92ALh4B7bCrm6jLa8pVfVCWLUQnsyzrLZdFJLjBQ
	 n0MYEgmE3KhdF2sJ0Z6pYzBQeN/2btC/jqR++C9WcHAIRHUJhTxCWGFuLKymuRERqEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=minlexx.ru;
	spf=none smtp.mailfrom=minlexx.ru;
	dkim=pass header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=sM74Msit;
	arc=none smtp.remote-ip=31.31.198.150
Received: from sm24.hosting.reg.ru (sm24.hosting.reg.ru [31.31.198.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5947E606A31F;
	Fri,  1 Jan 2027 21:41:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5947E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=sM74Msit
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=minlexx.ru;
	s=dkim; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:
	Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=rc8P4rJXkxcF7eqphuUHCb6IClh2TkBmMvPsGYL6cd0=; b=sM74MsitC+DxNDXF4Te23Hi8RJ
	wrK2NjSnHzpmlKE2BWsjsKJj/oS3SrZcDY4ex5Ccvf2Mqrm6t5w3FvqpcDuQrIjicjjq4FTRWAdmX
	chasAjgDjpRpzICouJ/jP7aHXOmX/OjBZkeGJ5NeyfZMV3IpMeFg6s89KdVuX0Xdd9O4=;
Received: 
	by sm24.hosting.reg.ru with esmtpsa (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(envelope-from <alexeymin@minlexx.ru>)
	id 1xjkN9-00000008uuF-2lFA;
	Sat, 02 Jan 2027 00:41:16 +0300
Message-ID: <3067aabf-264c-44a4-a782-084305fa419a@minlexx.ru>
Date: Sat, 2 Jan 2027 00:41:14 +0300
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
Subject: Re: [PATCH v3 4/4] drm/msm/a5xx: Use the downstream GPU idle timeout
 on A508, A509 and A512
To: fabricioakio@gmail.com, Rob Clark <robin.clark@oss.qualcomm.com>,
 Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar
 <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Paul Sajna <sajattack@postmarketos.org>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
References: <20261107-a5xx-gpu-pm-v3-0-e2480408abea@gmail.com>
 <20261107-a5xx-gpu-pm-v3-4-e2480408abea@gmail.com>
Content-Language: en-US
From: Alexey Minnekhanov <alexeymin@minlexx.ru>
In-Reply-To: <20261107-a5xx-gpu-pm-v3-4-e2480408abea@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/7/26 23:26, Fabricio Akio via B4 Relay wrote:
> From: Fabricio Akio <fabricioakio@gmail.com>
> 
> The A508, A509 and A512 took the 250 ms runtime-PM autosuspend delay
> of the A530, raised there because quickly cycling that GPU's power
> hung the system. Qualcomm's downstream driver powers these GPUs down
> after 80 ms idle, qcom,idle-timeout, on SDM630, SDM636 and SDM660
> alike.
> 
> Use 80 ms for these three, so the GPU powers down, and releases its
> CPU latency request, sooner after its last work.
> 
> Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> Tested-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
> 
We've received some not very well explained complaints about this change
(although I didn't see any issues with 80 ms so far) in some AI-assisted
PR [1]. Only this:
"Raise the Adreno 508 (A508) GPU idle suspend timeout from 80 ms to 250
ms to prevent premature GX/CP power-collapse transitions between
interactive Wayland compositor frames on SDM630."

Could there be some difference between how compositing works in android
and linux/wayland?

Waiting for further clarifications for now, but I just wanted to leave a
note here, maybe do not apply it yet..

[1] https://github.com/sdm660-mainline/linux/pull/292

--
Regards,
Alexey Minnekhanov
