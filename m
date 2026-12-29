Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546052;
	b=pWjLGZYCg7L8l4l/TIif2yCtJwenJ2vLnvyGaisuhSSGIHtw8Pr/aN273UdkXrqEYpWo
	 ODnW710a6dyKWGsU/8Vq1lOt59WlwIaTX6UmMxe1D/oPQDbFvfrvaxMhODUmCEIM5zBDP
	 tAkoNGrWkqr3j3R9Bsy2MAFhPgBtrDefECzpoqlg2cMAGqAnVqd+mJKPXsqPlh0Bk/PTg
	 VEhoxxFk0bdxcNdcRjyul97aAeSEKtr4dxti4kKl5w2GB5P7FiT0B5UR/LW3PkFEGKBaA
	 /p29/JxJkq98Ldqb6bMvw8olFaA1xZv9tLLyNtxutUk5RxzKAWdmutPcdyiJf6NVz/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+jGx5VVgUjev80xV9ArLZXenRhp0mPeaWIttFJBlqts=;
	b=5PoNKADSEx3rksr6Wc1/434AdfDvjEHPvwIVajedqsS4P+CQGtl//7z4wf/Gu2SP4j0N
	 RenFaTRIwePIw2pip5TdL96h4NWARpsJ+/oDdFfRp5nGVuDkqpWsF2oSrxAN81+a6z5tf
	 eX43wua2cB2EpKsjpKe7ljvI8xAGEVRGZRCyrxCthoW2k/qnxzszXZtA7eO+MeSkomvky
	 AJ0sC2MTYLWgyzoFsdw23i8RTclxIjphLTDDunS6s5UjHakOKLbyuwZK3X2cTOBUpfeJ4
	 1hiy3OnSeJGFp1u6Ve/tP6bn13C8kYAL7mTURwLG9ueVHQsfLp6Vnk2VJPigI5ntmeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=joZWF+EJ;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F03B606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:07:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F03B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=joZWF+EJ
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38acbc73b74so5977007eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:07:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798546050; x=1799150850; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+jGx5VVgUjev80xV9ArLZXenRhp0mPeaWIttFJBlqts=;
        b=joZWF+EJE+gSE2bbEpRc7h2BAYMCVQrehHkJUFk0nEtt+Q3uUWIisadniMt3MtFol5
         nxAi6WIUyLAhc6H28ubxr/wXiROb+T1RxOYFn56P4mrZlljeV8lnCtvxzaNX0TPQGJM6
         LvTjsnYx9E6EunYReuQ9hBbooWXvi6oAHawwMheO6mlZs2iABjS3I9Ji/BN/7KyeNJJ8
         DXnfkz/HFsCdUB+a5/fpsxCbahU/iq5OIvOWNW7bMSv9m/fnR1MUrcjqUKyNLHFP1YOJ
         nNi/8Oa+RfTwdlQE+fKqzs9ftiGHT7OwNiB/drfjJ1RgHAM2/LP4Y1/iZPtqLfAcgwbz
         DHOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798546050; x=1799150850;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+jGx5VVgUjev80xV9ArLZXenRhp0mPeaWIttFJBlqts=;
        b=lIMgNzaQJ2lT3mehdh5PTzamtMJSRrS4I1S2kmQeiKNUk9NugHSDcD/C5UC0qnyUg6
         kWcXS5m4TJ24oJFyR7UVmxK/+ct/t69x04AgBJrJ+z69PBuX/WgdMH7REA+qmjOFysBr
         F4BpGvrUVog8xN1ogzpdryzfUEM2eAcJEGozIGZpv7A6ma8wphq7zVjlP3Z4fTF+Kgvm
         hRBWFwtFYAIx8HZKd+1nMbKvG9LJlxriUvrY8e+kE3AYlyP8u61X2Prvjz+brSqKljnl
         b7GkyT5tsK0cvsEK8QGuLfsgGAw+JbtOSEBF1fzJ1LjwIsxzSKbhKKlOAm/GD1ed8UsA
         g6dA==
X-Forwarded-Encrypted: i=1; AL+hErFIzvTyed70DdTEIRVSm6Uzq9YQgnCcS7ZDEUT8wXVQ+wdIjZdweJb+tStlIa8dT4QjPuAZEGwFzPil1xY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1+ev/wQQ5QU2lghyAe/qedBVVOLboRLddHDgYA3mUcbNqY1A8
	70274Mj2Jf5jCOU8IKmYoGGFvIbNKL7w3NWF8VvqNMt/GjYuGMd1gVdu
X-Gm-Gg: AZFdTZetqKSbUph4cgkZW+vUw6YAd05j7OoU9cI10EcsIFUAIMGzNdJ+XSwNoI/NHMS
	WhKCOA/P8Qecv6bAjphX3R+rTp/tda9n3EooPH5dwRIPVN/GHNJ3XzVTYr3EnFlxWXasVT2ifYT
	XxLVl5x7MYW2y3iaZYJ9lZnD7ozHYlIPUIY1IGFVWeHmC4dAEEPLSGyOKaFqIBmxExI+f6L1o1d
	xRWTj5XIzJzeCmRNIdYj8V03E5sDW/GCFhta05U5nL1F50G6CWlMUSaQ8jttz2AquveBGHpBLb/
	3hllLFbwYyPcXH6pLg/kV3MrP5IGQ7/+cid7uFQg191tofOC52s2bXowA0gP94Oq4cDCaS1+qXl
	nJitAK4DKX29oJ8Pz8Gin3NE1L7vB81EbtYwbdOUfmUxUmyUXJEK8oAOOHKl2pv5hggYzZXvukV
	tOzjajKrOY/UqJok7X3xADJtT/lGgjV2wsQEHeFxn2dEucr9Ndh7puIKK1NMiWw/mJ+ptacRuA1
	FBnzHo01OP3GVkYLtTDgFhqPMxyeq2JhaoxHmQEy3AEzcXzCW5IN67e3pOy6tc6Oa8kdvaDO0bA
	ZFf1qm8mVmvc98NXxoR4e6Fvy2yLIYSfIBdHAQ/d/Uj6c5umcDnO+dIjmH6CK+GWWeQDBghf4Ka
	ysGo8JG9VHMiXFbUKh1d3mKn9aB3tixtIVngaz1DLsTgg1JoRbkmtBCogGAh73BfkF7eo9J/QIV
	zzkspdq7bWhTnUOxvzPjwxtSXqofXXhqCcCCknwX+0zXW7pvuSQr6yzr+Tyo8F32GK4hFoVLvfT
	+8LkhmrAhh9MTmtiZ/oUDkNr+O5FEXVn9Wj89fd4H3400vTeRQSsuekOTEq7RiGC3tzQ3zNIdYa
	Qwy4Uf0Rlw3PhRK2EQ==
X-Received: by 2002:a05:693c:a78d:10b0:386:6685:1492 with SMTP id 5a478bee46e88-38ad4b009d1mr25241973eec.12.1798546050240;
        Tue, 29 Dec 2026 04:07:30 -0800 (PST)
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm62599126eec.28.2026.12.29.04.07.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:07:29 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-bluetooth@vger.kernel.org,
	devicetree@vger.kernel.org,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH v9 8/8] arm64: dts: qcom: monaco-arduino-monza: Add QCA2066 M.2 WiFi/BT support
Date: Tue, 29 Dec 2026 04:07:27 -0800
Message-ID: <20261229120727.1510528-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261123-monza-wireless-v9-8-450d7d764aea@oss.qualcomm.com>
References: <20261123-monza-wireless-v9-0-450d7d764aea@oss.qualcomm.com> <20261123-monza-wireless-v9-8-450d7d764aea@oss.qualcomm.com>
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

On Mon, Nov 23, 2026, Loic Poulain wrote:
> Add support for the QCA2066 (QCNFA765) WiFi/Bluetooth module on the
> Arduino VENTUNO Q board.

I tested this patch on an Arduino VENTUNO Q with qcom-next-7.4-rc4-20261213.

Without it the Wi-Fi card does not show up on the PCIe bus. With it
ath11k_pci probes, wlan0 comes up and a scan finds networks. Bluetooth
still works as well, hci0 is set up after the firmware download.

I only applied 8/8. The hci_qca patches (1, 2, 4, 5 and 6) do not apply to
that tree, so they are not covered by this test.

Tested-by: Khem Raj <khem.raj@oss.qualcomm.com>
