Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267047;
	b=uzyMk7UnU56BRVPmayasGL3qMbHuBI+L8WuUbDb7Bn6BM+GoZ+jdgHFRu4/Y8pqCSXfZ
	 CsTVT+RGwoKEATN3jKK8HlZxeLvPEJ2jrRxKDSPoQZxac+rva8buCZRas1NMRup0A2Q2i
	 PpGNWT49QJXQaiVbezDH9wCHi5X5FZ9WAAoi/EOqL5WXbsRgzn16bk4C1j/J2moGQBnvG
	 pO3KRujJaQRvEBJDzFRLBTOFC9N1AyI/GUwCrhq138YUZXR/DQTHs6V0gqgbDNG3xRay3
	 TO08XCF+AJtxnO1yALqSj7C19Zrsyz2i1nTNHbsDHEhqxHqDILJpFZ9/yKBR3o+QYRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267047;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=czChYVDxdCxpQssb7uCQ+G9mxZ7cjmeK8VAIrJiuN6Y=;
	b=KEXj9lDxsfiS1xZ5jQC6zxrn4wZBnzqV62RPxYX1EIhF9Vtzz1SHJBxfXs591gl5DRsl
	 EF3v2hjjaS6w1jf+2frv8u2f4flSwEFpG5pqb4ZpMVnmOuCjZRhGHVJ6SjoUOQgWkAT90
	 Y8+5ChHT7vaWvaaOXNZSaHAMDvsYY6HPkZ6mOAV2XSxyLO9h2NUCtla5a+a9DvVxE7mFG
	 M2s1h9XeHlksWFEYsm6Cnt3zgbUuKjU/FK+NK0EOLKGdPI5ZewIWFaYfGOc4i8q3//J0p
	 rBja9AtThXe4qEHcmXzhEr9TMvuwF8OkGYdyFG2MIpoT6mhdkK+JLiVfYPO6OiKjKWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cKOB2iIw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB3A606A338;
	Thu,  3 Dec 2026 03:04:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cKOB2iIw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8C501F00899;
	Thu,  3 Dec 2026 03:04:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267047;
	bh=czChYVDxdCxpQssb7uCQ+G9mxZ7cjmeK8VAIrJiuN6Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cKOB2iIw+N3wt/itMKoZupp9p3rQivk+1L76mkyoQvQB5z81tYZjuTmmJxmq3NvTH
	 pMG0D0hcY9RcQwfDnjdZeXvcmKSMAy0MEHUqT4ZttIfAkqKBOd8AWoJOJXhZEFihNv
	 ky6FA7iuLqHj1ZVBxJEXsqaKVYSvZYYDgSibGtUmkF8GhjCa2heQzzHUJ7ZLc1uK/G
	 DxraFStxpsJF5Zqs0j1YoNtjcSAGat4sW/vBJ7K9TYMmvQqwz++YJQyrp4b59j5WzU
	 UaZqU36U6YFQqEvee7vfjjZDcwKWhMBdRodfN4B0mlq4cXdLrEvibYR5PDoQibngOI
	 8/jd/cPB99yeQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	jeyaprakash.soundrapandian@oss.qualcomm.com,
	Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Subject: Re: [PATCH v26 0/4] media: qcom: camss: Add Kaanapali support
Date: Wed,  2 Dec 2026 21:03:38 -0600
Message-ID: <179626702989.392760.13241152859149362681.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202-kaanapali-camss-v26-0-1b7285860a7d@oss.qualcomm.com>
References: <20261202-kaanapali-camss-v26-0-1b7285860a7d@oss.qualcomm.com>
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


On Wed, 02 Dec 2026 06:42:21 -0800, Hangxiang Ma wrote:
> Add support for the RDI only CAMSS camera driver on Kaanapali. Enabling
> RDI path involves adding the support for a set of CSIPHY, CSID and TFE
> modules, with each TFE having multiple RDI ports. This hardware
> architecture requires 'qdss_debug_xo' clock for CAMNOC to be functional.
> 
> Kaanapali camera subsystem provides:
> - 6 x CSIPHY (CSI Physical Layer)
> - 3 x TPG (Test Pattern Generator)
> - 3 x CSID (CSI Decoder)
> - 2 x CSID Lite
> - 3 x VFE (Video Front End), 5 RDI per VFE
> - 2 x VFE Lite, 4 RDI per VFE Lite
> 
> [...]

Applied, thanks!

[1/4] arm64: dts: qcom: kaanapali: Add CAMSS and CSIPHY block definitions
      commit: 3810c7556340dcf8d7b6a0bd61b98f846c86fafd
[2/4] arm64: dts: qcom: kaanapali: Add CCI controller nodes
      commit: d513c05149ce11cea79b3d9d0dcd3729ea6a9848
[3/4] arm64: dts: qcom: kaanapali: Add camera MCLK pinctrl
      commit: c7ee50e7cb9e9005f034f4890261bcaeb5f7de11
[4/4] arm64: dts: qcom: kaanapali-mtp-camera-s5kjn5: Add DT overlay
      commit: 807dfb950e3e4f447b7e75db8afaea8c20580e34

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
