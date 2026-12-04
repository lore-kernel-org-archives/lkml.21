Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421008;
	b=0jPbYSoc8pAM6WPpgMFKKFCfLqkFmaKZ1DCvSNCyG+/Y9tPVMAqGXKHO+ljuEJELXuW+
	 oS+6IT/h9MrW2HWnHpjg6MHvKpP1UzenvmSeXadkVtvPt6w15WrFvtC9iSHoDvXskuVl8
	 t7AUlDSHIBmJtLRvzcxQxTRxsBTMaWuTNAi+2IgahYIe9LqF2gRRaLmKS6lIndTI3/EVx
	 RffKYXYuBp9AEVi4RmUw31EtQB7ZemK2on7qFkcwjMDXT9cEDH5JZclBeMFpUlVwwqoRH
	 4GHNkFdBFh4ykYPGEKH32rZaWhtHph2Iv5einI+2tcZkYOGdV75vGzCPVLSCnGLBZTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nD7W18wxvw1QBEpnP/qo+b/ofVFVyC8rhCOMQP30/EQ=;
	b=2dRLCBQqoqQ9VhRbMQyu5iHIDnbPVkk3LPbjW/gPo1aNZFLX+PvaLDe9SaQCAaXlV2Qq
	 uQHT3b2IS5I9zdXuuk48lPX0Vd8o1xqQh1D/Ti5gltcSEwdp2YkrU0Ohm2myT8GXQk/C3
	 3RWNRBzXJnTmqu6K2x2EtS0ui0O3gOeIQWapGzZidgjIsgDu7+ZBjgStlF7mi2EjPLhyf
	 fSrgAu94YAh/LnFnzFQOTBtv47c7EQ7QqOAE9+J1y4WSE5STzx9fbDWr8T9bzu7sgf8FQ
	 +1Z1kNZRSY1EwXXrYuuzkYbEbd1L5RNKKeWvjAUL6IyjfiKV86LgoOQwCmN3EQUh5Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ztSSM+Mt;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C32606A682
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47C32606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ztSSM+Mt
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c513a854320so20913266b.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 13:50:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796421007; x=1797025807; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nD7W18wxvw1QBEpnP/qo+b/ofVFVyC8rhCOMQP30/EQ=;
        b=ztSSM+MtdX+T3YojXv10Oy22qLegMJcrO448Ee8xairWsdaEe7gMUXfAli7ynK/jV6
         js7t+1p5L5KYggKpegou+hnva7e109lb024khp7RMoXokUi0/x0H8qV0k/QUW1JY17Qo
         3LRRsuLhlGSNodLo/ZFfBO1b6A3pK1KY4rfVD/KvDQS7EtPCOglUxa6WbWhWe+Hl/Gb7
         FzK15vi+FXyxf27SnM3x82J6Lo0n4IrGz2oGASwYFx7rhtRLYL7tcWKEkt5dSCQv/9x2
         6MOP3nFVIK/nfvgjLnA+eYS0sqHcWm/C+VqlLxTE+hhgetovAkiA4BIs4mM1ctvCKlhm
         V+Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796421007; x=1797025807;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nD7W18wxvw1QBEpnP/qo+b/ofVFVyC8rhCOMQP30/EQ=;
        b=iB/Nod2SVVNkfgNwhDbcu6RvhO1Km/RtK4LLZFxumAI7SQedSq+IxVkaVb1N25cB/h
         meGEgH/ZZshZtj0WetYDDVpdLvCJarC6XX9FvCC4OhEjBApKGsZmgaS711XWOiYdN4Kd
         oJ+LzpdnH1uHSy8a6qLbbxqPlRoUlNKbzE/8hQTMxZAYXfojSF7O+TEXxWmNvbRjCf3F
         mMqnU8uvivVoiFUl6V675+SPfdaXLkH3f5mOXHzXugch2rLFMeyBoL+odlsqsoZLikNT
         Lytun67zzjTkn8ptXXd1M7+n5K56v/E+/iYDIaTTCByPhZAx+pOarJ2ObTwp0BbRTs8V
         29aw==
X-Forwarded-Encrypted: i=1; AL+hErE9qEpbNBBFZdaOe1YBYqJG4fQXcDBfs0zNesBBSw6KAeW28kZJwoBtpRy/Jsi9pQpA+cppVq9c+Aq/KHk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9oanQwoLuKg3nn1du5y+ArfHmGQOnhVIwTrb7P3OVA8E43xUQa
	CxCEcMH25y17aTY7w5NF5smTVR8OoojYMFZ9dCvnzKs3sUnJLY9T3XPr7AzxIs+J3g==
X-Gm-Gg: AZFdTZcEt90t1aN0tAOo5/BFKv2Cy5cbn+qa3cgLRqU+1GSEH3Dr+er/YzVHvkWYwxl
	NocOZMn75z5bWByr4s4+GsyXV+C2pRjyx5dAmOdjN8F5zWg1IWJL4UjEefNE3xEfmLqjG0Bk3Y0
	Uz24hFzPO9Llp1njZ5LzWOgbWu7GhRRNx6qqXmhplq3FSyB3fXj+k8xgmXHV77JhQXATHylSZKu
	4dH6Zlv+0Q7zffMCdf1IBXF+RC4qSl6rwG6pBhfzPp6tO7JLTCxsgLS825mZ92p+z/Nyg/82A6z
	+CVwIwAB2PAlXEMvsKVJ3yH/eFoHJls6VzAUys8gGMSBinFxZtdPm2eDAIbkXQ1uzbUOSTgW5r1
	dGKhGF2g/N3JySJkU2oGbl1AUXRdB3LTTf5j2ASir4iYPqPcc7hb88f4CkGBbS5HgBmz9nnjaLj
	8OeVW1L3gD3TmmTVT9sYZ1eWq+ViiybSu4a5xamxDQJGXZ46NqAoD0Q9sGOtEsINPbXwkHrAMRI
	d9PwFEemqzMenv3PtHpoW1qVLoaaWGIziDCC1dT9xM4BaNi8WhIXGCqmBMcNlETzlRx36I3A4jp
	HGx0w5ybIg/GZKexI1f0qI1uWApwTu11mlUg+r9zn0CRpH/0B44/8bRv+RYI4gihndfgb6e2yWu
	F1MlCXeVJjtwiimRTnfxNC7O7+zYXBDPrDQa1T+6+Wc0BEtj0FmCHgpGs8OV0DL/myzjYy7/GAN
	yJdUZeBQ3yVuOwMMRvP8XJOlkmrVG0817gkqEb5aX2FZI0/ehbATVOaPRF2sunGZFi1+se4Nq4e
	jHBi07D9aWDH3hYbI9Vc3FMpqVJcfNvYJSx8FgaHcwRGqzzo92HshB6kF5a+D3i7Q+phbmWKyau
	7UQJFVWPm2fZ1zKmM7K7uA6IPPP83tyk/agRQCSi9A==
X-Received: by 2002:a17:906:ef0c:b0:c52:3394:f56f with SMTP id a640c23a62f3a-c52621c01f2mr256564166b.17.1796421006601;
        Fri, 04 Dec 2026 13:50:06 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513dea.dip0.t-ipconnect.de. [217.81.61.234])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3805a6sm167332766b.28.2026.12.04.13.50.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 13:50:05 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: karthikeyan.periyasamy@oss.qualcomm.com
Cc: jjohnson@kernel.org,
	linux-wireless@vger.kernel.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	rameshkumar.sundaram@oss.qualcomm.com,
	baochen.qiang@oss.qualcomm.com,
	quic_cjhuang@quicinc.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	quic_bperumal@quicinc.com,
	kvalo@kernel.org,
	quic_pradeepc@quicinc.com
Subject: Re: [PATCH ath-next] wifi: ath12k: drop decapped frames with a source other than the station
Date: Fri,  4 Dec 2026 22:50:07 +0100
Message-ID: <20261204215007.13736-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <bb9e02e9-6738-4aa3-94b5-817d01c3a747@oss.qualcomm.com>
References: <20261122210809.2087836-1-julius@bairaktaris.de> <e019d2d7-de8d-44aa-8fdb-e6770938c409@oss.qualcomm.com> <20261128115312.428133-1-julius@bairaktaris.de> <bb9e02e9-6738-4aa3-94b5-817d01c3a747@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 11/28/2026 6:54 PM, Karthikeyan Periyasamy wrote:
> This frame report as address mismatch error
> "HAL_REO_ENTR_RING_RXDMA_ECODE_AMSDU_MISMATCH_ERR" in the WBM error Rx
> data path. So no need this code change in the regular Rx data path.

ath12k_wifi7_dp_rx_h_rxdma_err() drops every RXDMA error code other
than UNAUTH_WDS, DECRYPT and TKIP_MIC, so such an MSDU is freed before
it reaches mac80211. I withdraw the patch.

Julius
