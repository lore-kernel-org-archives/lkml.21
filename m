Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904745;
	b=Ow17HDh0n04UuprXUOep6i46RH+KvziKy2RyvQMy6WiH7fpkvk8adN83hX7+vfGhb0dG
	 PRWpEnTsdT5062tevzIBtOtHt0rNZVHvWx4fIck7bhiP88R2HOr33pbEQNqbMKOndJUSL
	 74AEDpWcpsGOkungC1LIafWzaM+L/8O5ipRJIuDlBDJdfrg45PphF2jroJfSrR2pzhpjw
	 CrDt8XdTsciCyXOH5sf7S6tfD/gzZ/1bV2ADv0IXUiacqnIHHqEWIWCfX7kh+0plbTo4d
	 c96gzIkA7wHOuhjKyMi4el8g2DDjsCNSmNMUwQLuJKleBhr1arAuk7ajkiwTQAUFL4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R9hinrfGLTIubYSuemmEMiPlb//OvWffYgluPOQAGt0=;
	b=r/44iIITF7UYuEPuPVMNXVgcBrJUcNQIV5J26z9h3jm2K7/LhwMQ5+DNrhiYequv0k0C
	 ui1oX/RDODtvrzIKAZPVyP97HFV7HKiSiKk9e3tqtgQOoHwzgQNRUa0i0cgo3YWnIwzVg
	 A5nR8cvbhQxT4T9lTYH93lmw9NFbFBRrbWt2IWaL9UL6PCiJ+zrjMKbOEVcRP3hzP2c03
	 WqdhYuZ//2smFTKxkeNrtoC7FrtYP0N2gOzMkAtFQwsIUb4DxvY5HVwLtgqstgWJlhO1f
	 yVA9y6YkYPVp5lj0nRqupadiwGt0Rq2YeIwajYzO3jz3XaZbofyYmuOj/no6puxWKQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EQcd3Dpl;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB30606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:59:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFB30606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EQcd3Dpl
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387486ad5abso666280eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 17:59:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904744; x=1798509544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R9hinrfGLTIubYSuemmEMiPlb//OvWffYgluPOQAGt0=;
        b=EQcd3DplXCg2dvKmCKgN/Wk8jTMrro3gRMO7fDEgV14B9HLSVsNEYq05kPaBtVw2LG
         4/DD9dbF1jKXhzwZa/kBsMyFdpTyx509cVac41nCL9A4oX17oErW7Nb1g1zVWTmPwZjG
         AFvFJWkY9tdg2RSsy+/TyJQhHaF0mINHl4ZTpD0RqrVHK3w4569e8F9MKeecdaTLvDJM
         Vc44AaF8EOpa1RXrZA5ZR8nlaApRE6Z202SjObcvJD5fFZprbODl3RzgqkNilAbh1s9f
         9Ml2nLe3HY81afZrw40OMJtBXMA91n5ZGknGybj5Ejh0kjI/GP5rp4hSFxg3TQwl/PUA
         X66g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904744; x=1798509544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R9hinrfGLTIubYSuemmEMiPlb//OvWffYgluPOQAGt0=;
        b=NRlOYy8+MvYqIJm7pmh3N4c3T8II1glR9wbwmC8JrIW540jP2qxadndhUaqm+hpLac
         4Bcp4ascf7pB4u8RCSciLm2LwK60oBt1sB7x3AtwpwOTSpT7BmGsI/m26IwHBGI0yf9I
         wib8CWuJAL/OfpuSNxkorver1d9lmxnfOAzH1wQJa7KHo4RpICv0SMIFLsI+/BPGcw1p
         wO8Og/vQXypAyQZUGoG+cm++UR1Oc7TD2TOyqQw+RpabDJ7GLkomyWNgr6VZjAeaHtxO
         QNOYRACF8Fs009S7sDDshu2jVGGtsDz2sxAi4XkAh6QxS+VPQmNyuKvyB2yAy0gsDFpt
         ymhQ==
X-Forwarded-Encrypted: i=1; AL+hErFWr4VO3f0mZFLdwNZ6Fb1My8WD6CXxlwjBXLBke3XGLSAMZ7kiBYDhgDCWKF85gBGATUet5FBY8pBDUhI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbSnVdET31pKqIJrjF8xToT2ZzPuqnycWEfKCwLUHH7qWELUY9
	OiUgVyHeiDO5bLsJlo+uRx2/lSIA9tRRocwE5KeCmS7AGaOeIGSkBbWY
X-Gm-Gg: AZFdTZf2fB+o1xSYF9nWUIiUc8EoId9Qyaw5ZvlE2wbNBNOLn4g2gDAgbnJK6wbq/ne
	6pMXywUu6rSWTxOQ91oc0pUrBL7op3ddz8QlM7NldvIGIuysKmNwpGoJvvn2xRtHoflORBzPkvy
	sDROuuXDROrhw7PUreBnZCF+JquWgGvZCAMiVpUgr03bEsj2B5RzrDMWSMQCRDUdxbXJpYUQnVM
	cl44ID5DWDxkTZtakVNfzzcQ/wBkwCfUeVgvjMxmjrEM4SFZT/QIfFbXVGGRJX6hJLpbjW60BnE
	x+0ayO/6KotAdLEbHR42FQhvrowY4wMSN0u/qr42Sa8xr1pR9buXozzbXPlGDXM30u/DOiT8n1W
	0AEcVbLZArbYSeM9aRM6wCGmTQdnvUwyqznQZf2oszhb9sVctwJc3x46YwSAfIQO1viVnkQBLmu
	K8XvGx1AV7qhYU8Ap9p83jPdXTeTJy71ZlA+s5qB7AQ13wyErG/85GhCOVm9rJ5dHRGNS+YLiqU
	uIYTpR9LI8jTD7eEsQ+YPIlHyUI2xXWmjKqxZlElVZZAq7qJV62OSmnLTt+rOk43dmfunGKlbqL
	XY2sYmTa6azLsvhvVcmYoCEAE8+wKqUF1x4//gtQauT5DU9JMH8=
X-Received: by 2002:a05:7300:d0e:b0:38a:4b1b:19e with SMTP id 5a478bee46e88-38b27839b8cmr676741eec.24.1797904743910;
        Mon, 21 Dec 2026 17:59:03 -0800 (PST)
Received: from dell-xps ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm30446933eec.13.2026.12.21.17.58.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:59:03 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
	Will Deacon <will@kernel.org>
Cc: Fabricio Akio <fabricioakio@gmail.com>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Val Packett <val@packett.cool>,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v5 02/21] iommu/arm-smmu: Add interconnect bandwidth voting support
Date: Mon, 21 Dec 2026 22:58:42 -0300
Message-ID: <20261222015853.1089366-1-fabricioakio@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201-smmu_interconnect_addition-v5-2-4d22c4b85e30@oss.qualcomm.com>
References: <20261201-smmu_interconnect_addition-v5-2-4d22c4b85e30@oss.qualcomm.com>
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

On Tue, Dec 01, 2026 at 09:01:32PM +0530, Bibek Kumar Patro wrote:
> @@ -659,6 +699,8 @@ static const struct arm_smmu_impl qcom_adreno_smmu_500_impl = {
>  	.alloc_context_bank = qcom_adreno_smmu_alloc_context_bank,
>  	.write_sctlr = qcom_adreno_smmu_write_sctlr,
>  	.tlb_sync = qcom_smmu_tlb_sync,
> +	.runtime_resume = qcom_adreno_smmu_runtime_resume,
> +	.runtime_suspend = qcom_adreno_smmu_runtime_suspend,
>  	.context_fault_needs_threaded_irq = true,
>  };

In fc543b428340 as applied, and in next-20261221, these two lines are in
qcom_adreno_smmu_v2_impl, not in qcom_adreno_smmu_500_impl. The hunk's
context is the same in both structs, and git apply of this mail on
fc543b428340^ puts it in the first one (offset 27, the other hunks 33
and 37).

So qcom_smmu_500_impl0_data gets the path in icc_init and
qcom_adreno_smmu_500_impl never votes on it. I have no SMMU-500 board
to test.
