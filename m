Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427413;
	b=wafNH9zks9fu2prn/mj+3QPv/xxU5jK+jm58t8kd4VUGnmmqjlDI4WcmHY/54ZXObR1r
	 oAaYs14XLLu6+WiArbCKmGC8TCUDnu6CIna5ZfMhPVWoCmkp9nSVfT45PQ0FUDorwBnon
	 8EAa8l9+UHxL6OQMzvDzZlHBXljd1tSnOoiDrfNzFMVo/4wzkvO8hWOESguiCTYccTOZz
	 tNUcjgW1DvI+b8/eTIPNuTKN4JIe0Vw8dPWRDSAI4FPsDY5IwoUlgKsTeSiwflsGS7va2
	 KuGPVmC5J4Ce425Zcy/okN2O+FUKzC281U/uuONrEpgXDY7rcchDZFQHOds7dyV+dJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427413;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Xz9L1LB+B2nQTOtrBga3kKDHa9aga/ycIpgzvzg+HRU=;
	b=dU+DONz1P9ZhdoRGnOcGmpbBCdw0tmFKzUqU4+I5KM3ibMzj0k2NUOhEN+A+/BytG4DE
	 qqGi4CRQUOL/5yLusnmtDYIbsuyH2YaIZYfEQuVmgONJcNae/UWZu4q/PzU5CmdyvUozA
	 pMQOZH2YoNrFgo/U9FycMzwqoJlN7UaqmiFQ/b51jfVEbyH51HwNzRyQpGK+UdigxeStW
	 6xU3MDb5vfS9yOzC7qDdEyTu873pahJsJJw21PVX8gjaLZhEWALSeH7tpmZtD7qsXvE7K
	 r+u8sf0EPCszsir0UOeGcl8REWRkTdqIN86o5UU7pgm0CLZJkRkxyefbF5YVK0+tuug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYTH+IMd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F1C606A6B2;
	Fri,  4 Dec 2026 23:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYTH+IMd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B8A51F00AD1;
	Fri,  4 Dec 2026 23:36:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427412;
	bh=Xz9L1LB+B2nQTOtrBga3kKDHa9aga/ycIpgzvzg+HRU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JYTH+IMdFXq9Sp8S6NQAXQrbdcFfys4Nf5xKIvyXxnHOtkH74+weC9OjS1TeI9/pa
	 NQ6mvUY6qJFqe5g0xK8/HvXgTDgUpzR+8ZnbCS9tmdQ5aYsN5jpYxhcqf0kAIAlubC
	 O2VIuAlinszTlZ2+eqpkECYNUS9xpVxne6a2RRsWS7Vk59kzuT611iPeScpKpOoCWX
	 n0c2VUBYAXs5j2YJUuKsygyLz8sPhtSfOJiS5yEA1KErA6qHXtyFLXVfxNtHLKO1vL
	 CEluOG531uFDB39JdCYNWtI9GTMIyV0ocRbtP0DndnyirmbR5kUIstGXZsZ8i0tjnh
	 5b7i72jf2BPwA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Jie Gan <jie.gan@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org
Subject: Re: [PATCH] arm64: dts: qcom: shikra: Mark cti_riscv device as failed
Date: Fri,  4 Dec 2026 17:36:11 -0600
Message-ID: <179642739263.1649732.10497047821449734737.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261116-disable_riscv_cti_for_shikra-v1-1-d7cc81f901e0@oss.qualcomm.com>
References: <20261116-disable_riscv_cti_for_shikra-v1-1-d7cc81f901e0@oss.qualcomm.com>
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


On Mon, 16 Nov 2026 19:03:01 +0800, Jie Gan wrote:
> The cti_riscv device is suspected to have a clock vote issue on the
> KVM enabled path, which causes the device to crash during bootup. Mark
> the node with status = "fail" for now to avoid the crash.

Applied, thanks!

[1/1] arm64: dts: qcom: shikra: Mark cti_riscv device as failed
      commit: 06ffb122c821264bd6f130a92955358edcc70a67

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
