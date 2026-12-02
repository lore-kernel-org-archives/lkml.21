Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212673;
	b=xksTzTbFgmdhW+JeVQwiHybktdaMIwxVXBDVh/igYxK1EX3N42WD+xPGIX3hULMxynkv
	 h8R+F+L/ypyvZS/W/vj8A8/+zoeAvD8qUTG2HpF5vtCGyGMWvU3CIi8hdx4aI49t7Jlku
	 tUG7FFvRsDLU2tX+ouxU/VUKTCfTlm4BWTkr3ItR0Mgh0QMsFHf/nW6IsFrLpAaCBeCKI
	 GgJQ6ppQAVwEo2QA23N2Tako22qM2noJVBVtXIgOa2Q5b32Z3Pt2Uaz9b/v2uHbJPiQsd
	 1jt7GoxNHRbmUM0R/dj3Y/R6+mUalIIdsk4xPg/eb9m+04/XRjGrzIq/uGdc3F63UvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/6piv6mywrUQ13x1dEpRZyAs5gQLB1OZ7R/glDh7Zzs=;
	b=Ckwrm89oQ2H0K6YJGgyQo9glRfzspX0YUumEQSGUaYO6TDytvJqYqxSyAn/VVwZLWdza
	 9nm5J/9V5FGseVfdncrm4jfXEtf7OCFC/jge4xup5Alc/8fSq96v23KQNIdZdUpjifaRS
	 ok1aXlhBnygI8ddB2NAypj8kqn35bbGWUiGTKkgJQr7fshIluBUDrEFKp5psvbbrtmB50
	 9eTWuK+PdwGNbc5Zuj9yhymzlbVOuEtsRWFH+3TmXeik0ETg7D5Peuryfn2CxSu4pCkK9
	 aIeiWO3BlzZy1yY+7UDL4d5kzJ7rphZX/e/9kxXI+EGlQr4ce6W/IEAmI9E5DbTXnHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uIcIJwEd;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7097606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7097606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uIcIJwEd
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-36a6ce64b95so4438783eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796212672; x=1796817472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/6piv6mywrUQ13x1dEpRZyAs5gQLB1OZ7R/glDh7Zzs=;
        b=uIcIJwEdZEFGkLUpTOazpE5yjAXIhX899kmGmo1jYjld+BVA6CxT/1GTKeti2W0o3R
         h+z1gBBXUlvRqT/H7IcaLLgw56avXGNOLzKhlrKeI+nL+kagD2J5pRbF7Zy8GAb/wpkW
         hFMnXlccu+aI79nC46TEMSVogpXPFaaNrg7Hq6u3gtw91hsP2bPWHIq/vLciggJvaZWI
         w92XqDu2XquiCsk47/IlBXfacOL8DvdhUoXZCn6Pj3SLob84bJ36dIGNU8/KSB4SIjTp
         elrm2xSAdPLHIU/mHBFjN6XqTAk6nIkWBs2Gaw1Z5LTkK88pul8Q2210FiRuk//1DyEg
         khNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212672; x=1796817472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/6piv6mywrUQ13x1dEpRZyAs5gQLB1OZ7R/glDh7Zzs=;
        b=VR0dn3gUs54vV0fVUVS0aGdV+EGYr3nHKMK8F+aSuLN42iS6Hims0F+EWfOC0OHBSr
         SqsuyqjgnNm5s2E+7N/WAB+R8Pw861a+ILjueD6Kzx0qJzPpF1b7FNU2Zm5ghZgg9JYf
         L3AYMKKVj5d7rm01fiZuPAgV1BjClh8K3kzupg/+F2brgf60UFwDPxAmMzPptc5NxSss
         LevYQd/0wb1SqjwSzgc3o7IzupoBLtQrduGvUsXpoCEtnCgkyM5+5Wb0D2ufUDtjLBX0
         pdJ9xwWZcXeQZ/aKFPakRRddQk3SwtCObvPwNEEjAdMzJTtzeIDywpmftiRmMIlXZhSI
         +IJw==
X-Forwarded-Encrypted: i=1; AL+hErFEoea5C3YiSq2Jf6lJqPIPVyu9NjD1gV2ii8DceSWw9set0YFyfWClLrq8LA5Xl09O+tkJtbQPYlz9Gn4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Pp9RPt3UkV6bnmUgcMQA/s7Q30nSDv64UnXx9Ovn94z4Q7oqN
	O9bsdHdUYa83wtoruzYT4vcMg1MX8hw7o4vfel2cjX/b9hH4fLuD8yo=
X-Gm-Gg: AZFdTZfxnRXODTJFqdVUY6UmkBOYCVjvebpJ5DRlxhKGgzc9yYqt5SxeuiVPN12p+7a
	i5jXGQNpldDv15MVu57AAuZQyit5WN84gzuHhUJlY2W25Dym3AFFuhyMq/eb/49tWX72YrlASRh
	EzXL9nB4rW8LYtRa1uBmiSrm1+J58XiU15DUswOigVT//q1JCQyz9M0FYlMmroI6pzx6LHy+8ex
	mEm3BT43D25Q37PZqiz01Hrs/i1V32XVuhitwayAeUTC8ZaZ+EQzsly889PHgaHKHKUDYzZvXvr
	fHIL5tWLp0WvXZ5Ahps8nTtB5eb1dTHlLg1/S2AxPOY2nL9MQAsE+3HyWjdiblcabTRIgHn6isz
	WZK+8B2AK2/pnIhvrs8OuMCvZya8kYYjKQpb1KvbUexFK8yhz8yoFKRf/+1+30OdugKS45hi4Wk
	fZ3DUzqSLnCSIoGknsosXriqUC+fNtGY8BIoAbL8rsFOSBkBmkCCAJaWttTG3/92ryAPzMbSL3T
	0uHgeY0S/wBEvTJ6b17XQ5xuHsU1q5fLLvQpReT5oCVLJLMV/772bTXHr93p6q6N0hq2cnMYgc8
	5fTgCpTuBAEAtFx7SVKpBA7h21ilvo/F/E/cdVEaTlMM
X-Received: by 2002:a05:7300:c696:b0:386:c4bd:7ff0 with SMTP id 5a478bee46e88-386c4bd8670mr25375087eec.13.1796212671892;
        Wed, 02 Dec 2026 03:57:51 -0800 (PST)
Received: from localhost ([2a09:bac5:3fb2:1a46::29e:b2])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7fc3sm105317822eec.8.2026.12.02.03.57.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:57:51 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Hangbin Liu <hangbin.liu@linux.dev>
Cc: Murali Krishna <muralikrishna2444b@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v2] selftests: net: add tests for the QRTR socket family
Date: Wed,  2 Dec 2026 17:26:28 +0530
Message-ID: <20261202115642.255726-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <aw_iRO0E7odGeg2I@fedora>
References: <20261201104515.45339-1-muralikrishna2444b@gmail.com> <aw_iRO0E7odGeg2I@fedora>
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

On Wed, Dec 02, 2026 at 05:17:56PM +0800, Hangbin Liu wrote:
> The commit description is too long, maybe shorter it?

Sure, I have shortened it in v3.

> We build qrtr-tun as a module. If the user hasn't loaded it, the test skips with:
>
> 	no /dev/qrtr-tun: modprobe qrtr-tun, or CONFIG_QRTR_TUN=n
>
> Should we try loading it inside the test script?

Yes, thanks for catching this. With the module present but not
loaded, qrtr_endpoint skips all 13 tests and still prints
"PASSED: 13 / 13", which hides the problem.

v3 adds a qrtr.sh that loads qrtr and qrtr-tun and then runs both
programs. Run as root on the same machine, everything runs:

  # Totals: pass:12 fail:0 xfail:0 xpass:0 skip:0 error:0
  # Totals: pass:13 fail:0 xfail:0 xpass:0 skip:0 error:0

I will send v3 shortly.

Thanks,
Murali
