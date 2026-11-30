Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028499;
	b=qCxym3NIjjDH7iltsfP9AKu12b+s+mis5subya+YaZ0pEXyw+QJbv/7badqu2T6i0ebT
	 TWXIWnQzDGL5faEE7bK9QaCWp487ewMKae1LM/GrcPBXXxCNLhZC5X56RJB8v7CkXZbDQ
	 YJguGYV9WOmp0KVJeMd3cFf8mftD9qpykxJm7Rt2s9F/hVDKuKpCNUnafTtM/q3JqZoJB
	 dONA6ANfsr0ALqYrGF4cjLtINV4rK4piZF7w56djXOTaF+ihcfBKOvOZAGPoCstk2chJ9
	 fzFZlHzYc5q9TxXTA2klwZ/9f/V6M35qZPG1f4L5VcpcsRuf+lE/LFr3cO5BvBJ6wSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028499;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=onHsg3QZkc5yt54a2Asy82M2VbUQvVu1ImTBn3nAazE=;
	b=CyOzT7GOG1HpCiSNr8e5+DlA+gZpVnONPRQTYRymFBrX6APFvu8VLvZxT0E9BP6Kxuq6
	 SCZ6Vh1TgcXqOjrNLBLDZj0454KDoNkwhqUM7laqox10qwZ264lNbdCUREqCmG8RhBOmz
	 bj8yl68y3hVnMER5HW5irHUk+o/3RsOzq9M41GmTCze6TJcTavD6kzFwv83ZapsxaCfvQ
	 +YubBzgSzifzyyPLTm0CqtObKmEwT3rphPzHUXD0LlpP1f8zx5tkOGyQfpgNIH+GxR99k
	 zLAre+ImvYfVQuucRi4l1gSlobbMVFHB1528FOq2OK51s8Skc0KLDU/qvmgGbKbPobQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RnQdydcZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id EA24F606A33B;
	Mon, 30 Nov 2026 08:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RnQdydcZ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id BDC331F000C1;
	Mon, 30 Nov 2026 08:48:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796028498;
	bh=onHsg3QZkc5yt54a2Asy82M2VbUQvVu1ImTBn3nAazE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RnQdydcZ1la1lskNt7WnzXZVYziGsQoD3wYGnAvForkjUIQCmN6ZFhFYtCgINWvW5
	 SnSFqGmh5KLNwMqwggt0tFZyawGJD0ve9IsA0kh0bHMBXImqNf6N3Q++oiz5yJPz45
	 7v41K661LshgPj60F14e7kiLDh5xKpyEa4QcvSiKDQt9THGBDOJ9Hbhhej4B3PyFXQ
	 +IJhd3pA0rQDrTdD2n1zmo4u03yiB5q0137SRrF65/tm/aatpF1rAnp4YYDkU/nYub
	 4tkB1Qv+wkTlklwTav8/jZBNZIw1R8I9W2WkWnkWb1SftHTA8q3eOvomJK2fHbh7O1
	 5+7OBvZnt4r4A==
Date: Mon, 30 Nov 2026 09:48:14 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Shawn Guo <shengchao.guo@oss.qualcomm.com>, Andrew Halaney <ahalaney@redhat.com>, 
	Richard Cochran <richardcochran@gmail.com>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v4 1/2] arm64: dts: qcom: lemans: fix iommus SID mask for
 ethernet nodes
Message-ID: <qdqdv7nghqiij4lo3fgzfpwyj3ecdtrjdpaladwu72gvtq7b6m@cmw77sohwdrc>
References: <20261127-sa8255p-emac-dts-v4-0-f0c5a95cc6c0@oss.qualcomm.com>
 <20261127-sa8255p-emac-dts-v4-1-f0c5a95cc6c0@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-sa8255p-emac-dts-v4-1-f0c5a95cc6c0@oss.qualcomm.com>

On Fri, Nov 27, 2026 at 05:07:37PM +0100, Bartosz Golaszewski wrote:
> The iommus mask for ethernet nodes is wrong, it makes the SMMU mask 16
> stream IDs per MAC. We should actually only use 8 SIDs. This has
> triggered a crash on sa8255p after a boot firmware update. Use the
> correct value of 0x7.
> 
> Fixes: e952348a7cc7 ("arm64: dts: qcom: sa8775p: add a node for EMAC1")
> Fixes: ff499a0fbb23 ("arm64: dts: qcom: sa8775p: add the first 1Gb ethernet interface")
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

Bjorn, can you queue this for fixes please? This bug makes it impossible
to boot sa8255p with more recent boot firmware.

Thanks,
Bartosz
