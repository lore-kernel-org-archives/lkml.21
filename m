Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798767953;
	b=w6KenWjeZCji7Mj6Zojywqmo+bhcbhANVzoO6dtOGPry1lUhSCwRJVmyEV6mZNm5HW/l
	 m1lGRdaRbyz2Mg4leRIAyMeS6kHrVtjlc71C944j1credYaoByUXqz2hiVrJjbKxB/ufh
	 1x6UaMVf4k1+7lusO1GiQgGJ2lpfdoCEorRoBnztkWPXy574UvPU6Jw6li4y9h0pYdVbE
	 ywakQLulV11QyaU7Smz8VLm+Lf30l8sO+czv+QmQVrz47U7R/NeJSGzvFG/Wp9cglEpSt
	 Z0yhRFaZMR5PHKErt05Hqb0rzl/LR5PbXQHmwV77P1oENXH/9VKkif95lrF5hap700Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798767953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ja5A9pMusPPmcWbVA9AnOhgYMXWM7RdgSzeYcLGX50Y=;
	b=wWFXY9vfo0VNVCN7kss86XrouMXe1iNK3dxS/3govntIOcvfXa/rQP6qpbxdQb1MqazQ
	 lXm5ExV7RMnKN2sHU44Z1unI6X4+9rllcWEdzxcoP3wRqsmDdcIGBGIFSV9xLYES+xsas
	 RbnvwRC7M5jjC8IxH598c3vojKj5A0EqfB33hqVcyBUjQU4e+MsgDEpxOmzeKx4ogps1J
	 5rqZ1b3lFqU8fze41Oqovp4I1dgQX4HKQdjMfuJ0mAQPHFHARRY+z86aqht1d+phl562k
	 VWvSavpxTYc836tq/svoo1qlf2a2W+jO0DovOyVYGfQJIk/10KOpMb6nZrcHTdCEAig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wU1v2yJP;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43EE9606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 01:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43EE9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wU1v2yJP
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-952863b7614so1305336685a.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 17:45:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798767952; x=1799372752; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ja5A9pMusPPmcWbVA9AnOhgYMXWM7RdgSzeYcLGX50Y=;
        b=wU1v2yJPSTUPle/oX1ICm4XPmDUysLJbAbt9tk4H8gHcUnxHe2fK6auNklrD8efRVD
         6j9xLx/xm+NMG7AWBxkXiZJGAmQJ2OJNG53QcBP6vklRsX5/t1oxZWOlq/3PxflF24Hb
         8I4esGFRBLtPyAFRdz1cyYYBISjgq55to9q28lT2u+nsanqMjvY36h9sRjVyOYNHeqdf
         +s6pJ/nJL8U3eoa6aBt2T4xhV07/HP56SZjN57k9HLgCbDkFlAvoLfllRggAQgDjEvvd
         zArCJMrDEcF0sCQmAUnT4ICPFQRTFl7UpMmVOpOV0/gEtm5f2igsoXLEmrADGfMFHSph
         D02Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798767952; x=1799372752;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ja5A9pMusPPmcWbVA9AnOhgYMXWM7RdgSzeYcLGX50Y=;
        b=N32KXDFWlot2TfsLlft3uyGf3gHKteR8M06E6ES5IQ+6YliEq32dOQSy/3h460jE5k
         Poeti6bN4BglRNJz/H4q4a86cEXlQ/XRWZswPu7CchdzsSw3uItcoWlxwc/f4TIuOu05
         Xw1zgOhUhEmrcbIK8DDxHqiMSHn9LWumapdXQZOB+v+aq/cweoC9yapLPX6nqzVwcBAN
         ntZOF9lE1ng7PXywmWnvvulMX3dmk4omzl6MilWNdUwfe7YX9dICEenrJ7m6Vi5xdTqp
         5qRDeCWEexVsFADY+hoJAXnjxt/lf6dMllXAOlTSfIy8V4IG1UsAoIfNZBeXWhc5kQzE
         0kbg==
X-Forwarded-Encrypted: i=1; AL+hErHjuTU5C24NiGWETK3fUTU5A8vFarcL9bgu7ozIkGLFNUL+21I3c/4pecmybBnStioUDStcTY02BBWZWl8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLxbIspfoibMcEFoia3tVx5kpgJxSDwzAYIvahVNGN3IeUYEQW
	WadQRvAdWGKyp4+JVWMWmf3X++zNiJSsDtB5oDy7JBrSOU7ZoZbCKMJb
X-Gm-Gg: AZFdTZd1UjfJZiz6kxvFMrvCa3a3rIjCe++aRd45wHAjoM0MXsf1hPEGVjXSz7moy1H
	7OocZHHGU3ZOvj5rg5UvGd5YP7fID2c3MCJe6v5FRblbQLMfZSo7d48gRpUjH+FJBIJ0MnYuQkv
	fVZOgprOrBKADmbRmrGlgM4uMz0Y7PbgZXY2B0q328s9T0VgE1yFQ49rSZiBJqpeLCO9kOHX2wY
	vwY28cMAtLV4eI4Mgjmf3eOGUz/fLoltjMjlaH/gBZY3lfSvNL9ID0FJipqQbR8863JAb7Dl/6o
	0Pmbb+QK3Ix9pdg8AK43I+85pIU37Upi/GLp+MGVE0FWLamGIfc4OorZNZtopx2FuQUJfQkwcA5
	rcNpDs82v7YSME0djslZndbICwhyZN6N/66G2jXYvGV97jLaFKKli/tWs3/1/CV2AfqvVy4kLL9
	TV5t3QKDGCJavUmr7LxusQ8GVJbyl6crH4R6M2nFXxXpHc3lNWSZBuuWtHYy4bjNYmnKJ1ywimK
	LGdzLomQ1rSUSvxl3VosgMiO9G7XgbTZ20nP9C6MdPBkHrfoMblZSVdwfuylljuGQ0kqaakbOcL
	wy9nshGOCjujjFr+nUmR8sn4owMjfVGeUjgyNFzK+mHOTifL2UnbFvTZ0cq6k6yrBkY4Bc/9BBk
	W+2SPZpuflquEJOmXuY/sYT+aeGZRnCft+qji9NcTMSqpmhG/s37EgPi39xKXE4XqwdL4yI+UzN
	rNiBEMgU645A9oZ8ukpatPlqhv+a6GIRjzOPWkqt9qh+kbSA/yWa0t
X-Received: by 2002:a05:620a:2986:b0:949:6b50:417e with SMTP id af79cd13be357-9562b5548f1mr6011571685a.27.1798767952152;
        Thu, 31 Dec 2026 17:45:52 -0800 (PST)
Received: from [192.168.0.30] (modemcable047.139-175-137.mc.videotron.ca. [137.175.139.47])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9525d587ff0sm2876436485a.21.2026.12.31.17.45.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 17:45:51 -0800 (PST)
From: Olivier Pinard <olivierpinard92@gmail.com>
X-Google-Original-From: Olivier Pinard <OlivierPinard92@gmail.com>
Message-ID: <f9233949-f60b-4d7c-b193-441a410cf01e@gmail.com>
Date: Thu, 31 Dec 2026 20:45:19 -0500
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
Subject: Re: [PATCH 0/4] rpmsg: qcom_smd: Fix GPS stalls on the Fairphone 2
To: Alexandre Rapaille <arapaille@atlr-engineering.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Stephan Gerhold <stephan@gerhold.net>, linux-remoteproc@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261228-smd-rx-fixes-send-v1-0-fe09cb9bc14d@atlr-engineering.com>
 <dfad45d1-32be-49da-b7b5-1148a8f59971@gmail.com>
 <VE1PR06MB70860622E0F44FCE258A62BB852FA@VE1PR06MB7086.eurprd06.prod.outlook.com>
Content-Language: en-US
In-Reply-To: <VE1PR06MB70860622E0F44FCE258A62BB852FA@VE1PR06MB7086.eurprd06.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Alexandre,

> Could you reply to the message RAM patch with these numbers, and your
> Tested-by if you are happy with it?

Done, I replied there with the numbers and my Tested-by.

I have also proposed that patch, with you as the author, for the kernel
tree of Omamobile, the Linux distribution I run on this phone. It is
waiting for review there.

If you send a new version of it or of this series, I can test it on the
Galaxy S5 again.

Thanks for finding this bug, and Happy New Year!

Best regards,
Olivier
