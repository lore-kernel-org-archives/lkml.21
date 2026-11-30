Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039772;
	b=hMK7IQFVO33LYx8YW1lSu5z1rLtQxHkhoQoQC/24AqUWDfKw4ADbyDsfG45E/ijcUOs+
	 lyjR96RMlAwb6ypT0B0Oz8Gi0/yARac5IUGbhARpGPGNUWT7SiKEofPxAt95GuD6sQB+I
	 fTwH/SK19nEI6cKQP5FLm3HE/4k0XchgdypAPSr3GvM9s4L8+NWgIPHGCUDx/NcocDMgn
	 7gj1P3Z/7euYvOfie3RsMFVUvIHm9I+XaGcdH25E/tm98PGwshhUeC0Oepl6DGqRhHo+f
	 RyVXaPaaWGHe0COCG8uWuEiO0KExzGJX20GBGqd2yAe+2/3C39ZR5nF5ijuYhMXPsrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LyMoB/+buuTCJZMAEg/EDFxrXV2zUPBgPMwDSNwGhsY=;
	b=QaWnzwTQIOL2Ump5sycjO0LHUXTYY46epkZ47VeByXrd2ci5fTMFe+1LM26EljzG9hZ8
	 8qQMMWqP2exdrF4uPuQR7lh9HPKmwuueXL33Igm+KpKOtRoPPXIrzHO419jxasC4KNY02
	 r7fK1vGSZ0XAp33nWDwbFqSdIzlOTAKrJGpcS7Cyq2R3TnLo1DgCT84MTKnSoei1hVzcj
	 lY4AyHQrPEcuXibedYjDP+MMpn+WIQXd7PKqj5AHP7s5DkhjbN2RznOY9xnPs575KIHyQ
	 wZ1z7o9dbdKchbMxN16sc+1WVr2icEDRwxDsmDYrZSHpUVWIgdAkL0VDmokKECBzaiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d5GSpoqe;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21637606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:56:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21637606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d5GSpoqe
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b67f25e6e1so5059101b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:56:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796039771; x=1796644571; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LyMoB/+buuTCJZMAEg/EDFxrXV2zUPBgPMwDSNwGhsY=;
        b=d5GSpoqeVstLBOB6Grgq0ZScqkbLGatpqar6buhUuHJgEzXoafEeGwSx4OWYzS1DP5
         X23QAcTh3AmxOkQsXTbxKq7TYAPHC4+ObEtndHnTk8Q06eC34fG8fFh6VO9DnRtQ9ME+
         8LDfJNsjOhwgyTJshQ6y7HQTEY/qi26ZdyALzl6cE7eySLNMKnLY++3RyGUbXsnnnw64
         cvqc4jBboDvkBQU0Lt244aFRXT5vPmHJLZxFqqai37Q+4g963GeUQm9F7MFdGWb40eGy
         kdcmg3iVLEy7rbin2H7z7nFZgUbFbFX93HT6JbpuayYGBNP0HqBIAWSTS0mwX2iEe3zp
         WJIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796039771; x=1796644571;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LyMoB/+buuTCJZMAEg/EDFxrXV2zUPBgPMwDSNwGhsY=;
        b=oVC0Rm34JFKg1kLI399OzV2iQu5SVbNErTZpvdfpUMD9w2NqOdTxScY9Db9iXYlDit
         N5/gd4o0Bg3WwGa8WfNfSNayjcfwytxq1Z9+Su0goRbILdr2/Wo+KhK7HI8HJxTUkiWU
         LzRqSbSd4qSBxC7xir5DlWO0Tq3x6liAIAdps+ZFEvHUCDSKDk34PexH9/awVovbgpV+
         kl8Ix59MUl16YFj48plSIQUxRdAZXGpZskTCXYirebIvqgxCY3h/nrMQ3qja3Um/WkYi
         /XEvBFXiadBkYvWFOGxyc5g23QSt2yNfFtFWIriBPxJ0yjHoWRxpd/loKXSuWTt4cWUQ
         ub7Q==
X-Forwarded-Encrypted: i=1; AL+hErEicHflDSHtCIUFsbbdb/zccCaxNpiZl6uzqZVUEjQ1tdUemkXXm5Zka073vXowePAj7h3BNF93m1hbR0o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Gmm/kCbDKNeSN31GQzkhXAlwqAvhjCJBdkqnJFyulx6H/Y8co
	6IGDD5DFvMpL66oSZd30kOmkSsgu2YWaaOrWbDcLtZmbygCO55Bmlr81
X-Gm-Gg: AZFdTZdQJtpoW0Wpy62o4AW7KiW57jtZXB83zaePFFCkpuY62tHXzjAjDhRqHxlKfTj
	rvOunDeBmvqK+4nYZyQe7WgSqKpaiP9Inr6AEZqy476HRkoK94EuHN+p7VGrAj46D6dubw1bZvt
	wbmsFYWItBzvYP2RndJ84u6Abb/QYzCqJVP1OAHEwrdLzwM/NskuIGAgedFjh3njORoQPQ0EquB
	7UJvFmvba1ck2A3rTCKY/aMdmOOz6ZY0e2dcNXZha9FT0mh14xBhpYfZpN83jmnQ1Zl7bg3pyry
	wrmVf+8PhR1a5lNbPw2zTv+h5+y26Y7QrUAcoPSKMf8+7qV/RfTzREW55CfEW94YbGihbDDLDmJ
	ojieD4Y6Y81G1LbnqqwxNhrrvhonOSdW5qoiKeqSyV4uKuIaARP2ocCjYbeU7Gj6Zso1Eoz8Osk
	k4YSxGhaeNHDWOKENlNNCbvNeTPv1a6sLmpREmzNf/Su88lLr89CwhiOdq3EHQfmU4DcrqXJiW2
	wAG43Lz1xSuJr3ESMyvuq8PcR79wzZP40x6fkgfl25l2Aqvddmo5BZBuyP5ZUz+s22rQoD2QImq
	ndq6RiELzNCPbOQ2iaQ2c56vqaJBQjnKYA==
X-Received: by 2002:a05:6a00:aa07:b0:874:32d1:d3d8 with SMTP id d2e1a72fcca58-8c87c196752mr34003962b3a.21.1796039771382;
        Mon, 30 Nov 2026 03:56:11 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1cfa0sm17356742b3a.48.2026.11.30.03.56.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:56:10 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: james.clark@linaro.org
Cc: leeonion.muyu@gmail.com,
	leo.yan@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	robh@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] perf: arm_spe: Validate the inverse event filter against PMSNEVFR_EL1
Date: Mon, 30 Nov 2026 19:56:04 +0800
Message-Id: <20261130115604.1129953-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <"da259d87-6b50-4598-9c7b-8f2aa978d8a1@linaro.org">
References: <"da259d87-6b50-4598-9c7b-8f2aa978d8a1@linaro.org">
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

From: leeonion.muyu@gmail.com

Hi James,

Agreed, you and Leo are right. I'll drop 1/2 in v3.

Thanks,
Ping
