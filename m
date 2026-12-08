Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692457;
	b=vYlgczuI7HzkaqIOajveEZAAdNxn/G6e5MqwfouSYL073KDFKK0dPWyWjOiYccxDasxa
	 LRZ+21INbxwIX77udhv2aMRPlyoN+DiM+3Jfz+dDZoHVQkJXukNna/323CA3pwS3RaSO5
	 w6i66Ib+GT+NtsW24uhzpNiNk6wQaVlzI/qz/5vpWmB5lRKaRYAuNU1JzXU6T6m/oA+Ls
	 uZ5TGi8cFDw6MNruStvMravmmmCe2/cb9EPXPpBDfSYGwots3iO3rDpRG9Zx4NKTs/eQS
	 iw6RpmBSQ0jnqLr9B8b3wdMtUBVC8+nIUPLOzbTTFGJBFXOgif7teGyLZJDF6Un9Dbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zrMgQGIEAHWc4RHiYidRBUedFbxExELpnsNPPQHEbxk=;
	b=i2fZxi92MzYjtJa05I/rHEDmO/0FF/3nX5mLJMQY+In9QEz251vfAH7O3S7ZBA46hAWq
	 R3ouH1NoYWkh7uan3iMXGWnBXyzSFQmW7AqIiSV4S8AWJsn7B8px125R1XmdaYmxREq/C
	 XQ1DLG4l9+AcoKPE+lTFdOIzK2FYpor0Upva0U7AHUhilABcJbwQe+NKzv6SaLFn83EP1
	 hNxbFX90rhUgwo5LLjm2zwMU1cBjZwIUPZThEp/cMJjsoE4+jvp7eocGr+g0LelW1NoA+
	 y3yXc7ANfLgoXcyuh6DjB4G9LtupL/iyP40q40JRUMDQqliuEGChvqZ1v3yW67rVazw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OgCUyJOz;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D06606A338
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 01:14:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7D06606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OgCUyJOz
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-9214032a2fdso35334236d6.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 17:14:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796692456; x=1797297256; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zrMgQGIEAHWc4RHiYidRBUedFbxExELpnsNPPQHEbxk=;
        b=OgCUyJOzDNg8XiTFTnKPW4c2Un2/K5zW4iS7JesSBSAiXVXSgmUqNPHy6qL2fEWhUO
         v0xnLMI19BYionyOG4h8dvrbrKIYlBl/xKtX6i3eb5cI60Q4oovvsrDn5Ftj4+KGu3HC
         rIfvCcEtMMSGHtgoPKcRZM5u8UUle64hIbjcTvczkaxjqHz8dPAGPUo1DJe29Vw9wNWj
         d+OzpxKXcqWNEK+iamJLBzctd0hqrxDXEprKzpr86i7oF6U+R8cA4a3Rackdd8aTir2Q
         yA770mJyuQheuv4HN5K0Dur2KR97OUx4AD9pOAS0IBCfDse94LITHtV6BRoVUcKcjlcF
         ifZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796692456; x=1797297256;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zrMgQGIEAHWc4RHiYidRBUedFbxExELpnsNPPQHEbxk=;
        b=ZdqPYIiH3dxwUeBYvFtOZP78/NJhWafuCZnp0F1Gg5/KMznmi9NloRoxwsFsAu/m0l
         Fc77WzaKiNrsuQBbkGxJY4MRlLdyRS/eQEMFEB/4qD6MwD5jWK8aAf37PmhZWGHe5SFF
         EkjyEA6ftzbqMIsmI9U5L/udw6qRBAtomGWgrDUsEmekU2YhgTHipRcJZyLcIqFeiBKC
         EWiSLA8nxuzpns917+5Ec3AwxDMBrgNQb2I7cM2REpSZR5OkUKxyXbHrfGe3PezyuAOF
         CmgmZODWs1y+9ivbhLMq7SsfGGukMlH+8yZM6ESp+3+tGAXS788IF1BicLUi0SZyZvNt
         dxAQ==
X-Forwarded-Encrypted: i=1; AL+hErG6+56B16wuqt8BJsP//srB1wjCQcqcL5ikMh1ktAyF80rMVgWmEYZAT21yDYBh4GEHFWNJdNcH9LI4ick=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5iuyblRy01LQQCjdIqZcraBp3NGlT+wpB1UrMpJM3Rf7fBy1/
	Xte9nkPlWLKlmhhX+G6AFp3+HzFYhHd/dJhFc6oEdB9ba8bK9ffmkAL1
X-Gm-Gg: AZFdTZcfeAd143MZLLDuaXeqRNkFA//G9GGDgw7x1lgx1SAWqsLOsk5EhGsP3acnZHL
	fu4gn86oOAAoEd8T41OHbKbZ1Jw1AfuJLUgFaU/RzGCU1DK+ACrIuHVtGlzQJXaUmmv27BVoAWb
	kPbzY6pnQ/a0UGTU494VtkG1a0yIeHE84y3AkMFiY/IXakGKwAUtcY/5QbVEbWYX3MCuao5Uj5L
	bp427y9fv0lbcCdnvFlSocC8vmcb/1g/EAOhl57UePewSklSvNevwzsQo7Kd//x9Cjz/OICiVMx
	DleaSksBBDI4EQ/pJFMvlgxJrWfW44RXs32tDNsh6T0pDWXUcweADVAs+5kNPz/WbYXizFimbnR
	5Su7DlsKafdhXqwU7Gw4QHzAF8KS+8wSXQYyFHqWRaWDSclcOYOLXXu7X+l7jM1dFhte76TfOq4
	DNPcIwlSeZLMgNKrnaNUp/sf2njWpRXEfzenjZ55LZjIe6RMXOKF31GKuFtxnBx7FubM/d8Ow3O
	IWsTJZ3+aswDs09ls6KnH3hh9LaJBOSUs6LNmzcgQQttiM2jbzbtWPrrwqODuvOP/Prar5Rj03D
	X0D0r4VpA+/usv0xVi1wj2cmvTL+CKEfgpyRtgUo7t+a08nfxR185g115eSEnA0lMq4UxemktJN
	vCma/ci55zgWjzheovEEpGMZYmNjsfjE/0B/AOsiKsNqpCEKlut66qdpydUTMgroog8zN+WwGBn
	K/U+1voWcHfvVVSvoVawfeu08JDaEkHwcawiX252f0zkKEr/JvcgZDYgzf6wiuwBybt5NP7ZR1v
	KZgwrm2WQ5JrjCo1aPEulzhbzgAB9/4oAqPyhsy/ZbdJQ==
X-Received: by 2002:a05:6214:458b:b0:921:d305:6408 with SMTP id 6a1803df08f44-921e244b8c3mr189346106d6.12.1796692455691;
        Mon, 07 Dec 2026 17:14:15 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net ([2600:4041:5046:1a00:7d5a:9547:311f:f4a3])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05934e1sm104626686d6.24.2026.12.07.17.14.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 17:14:15 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: defconfig: Build the Qualcomm CPUCP mailbox driver in
Date: Mon,  7 Dec 2026 20:14:13 -0500
Message-ID: <20261208011413.3515-1-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <c5c7b9f4-6aab-4216-acc5-b25bb6ef3ceb@kernel.org>
References: <20261204173950.21188-1-jesse.casco@gmail.com> <c5c7b9f4-6aab-4216-acc5-b25bb6ef3ceb@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 05/12/2026 04:18, Krzysztof Kozlowski wrote:
> defconfig does not fix the issue, because any user or any distro will
> set it to module and experience the same. The drivers should be simply
> fixed or made non-modules.

Fair point. What I see on the A16 is that once cpuidle is running,
SCMI Performance replies no longer raise the mailbox interrupt, while
Base protocol replies still do. Whether that's the CPUCP firmware, only
Qualcomm can say.

Until then, would making QCOM_CPUCP_MBOX bool be acceptable? Its only
in-tree consumers are SCMI nodes that carry only the performance
protocol. If not, I'll drop this patch.

Jesse
