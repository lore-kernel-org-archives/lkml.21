Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267039;
	b=hFMwXs3wLF+hFqtnjVsf41AK/NDjBGXBAqeV4e4IUafdQ6pQ41wOGIztIKdl6ULcwqdP
	 q398fIcwJeEDaGgCyea2KOr5kbd8Wjwss8RSqfbhd9Qy0/21tnnlfvw/Fli6xej73pd9j
	 UTCzxjdp7sWnmlozRgKU0eovUYhBWsnDnHL6Jpz7flAq7c13DhcfoAMG1qwGeIVUl3/81
	 2rZD4IXHqipX+CZekXgFuxHAqKoTb2PQBhvMuKYUm4ofEIsNSLA3po00noPAE8ozFxUFt
	 sGfRsg0Ufe0a2/YI5PvOO2NBdW+lrmUBqc0Lv97g1X9NE36Q2ZsiSWM6ziV2iSv6XXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267039;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xSt3DACm2r1E0/LtyzSMilEljwnXFihKttGnsENHXZE=;
	b=2qgR/CCfUY9lCEGYjtrxC/m3EVqJ85RowU6LSf7rdxZQVy/0CNcaupBRhijDcc8Im0pQ
	 pDL8/zqL3zbyOXfx6OFt3EauJYXwgbGJkFRuCk5lfov0DPO/FR5raxya/Zvl5uJzU6Vpq
	 7bzj+2W+YST1aU0DY4gL089jE7v7DeTytS0/EO4MN8VegOVDqTa+siYV657V9Sd/UVVh6
	 +00/fmD23mcfvoVRPsu0q6vYg2KivpTZTig0eGQ+ueE+eKsDY6R5areYuaThoSbp8Mna3
	 Nl4avnweosinK16O+yix5IU0jwhsL2osr4UayJ9rUWjrx3rcip6hDcWP/dAYrviZSfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fFV2k8Yp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDE3E606A32C;
	Thu,  3 Dec 2026 03:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fFV2k8Yp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 348DD1F000C1;
	Thu,  3 Dec 2026 03:03:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267038;
	bh=xSt3DACm2r1E0/LtyzSMilEljwnXFihKttGnsENHXZE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fFV2k8Ypwj0ZXgb2dJZ4cX5ngvy/H0+wFp38bgNMDiOEOVQ+qDoitkd/iORBgBB2w
	 6lzhnnFUKCPfAXsxnEWrxofgjzKpUrkL9rN+rwhVmuWnOTXx5A9VuycqDy9U2bx2ge
	 jeP8F6ZDEFM0/z9E5L6/WzzSIF8Yrcz0ptwLjz1CaR+7iO1nBKmWqrn0pO9J9P7HaV
	 6Js52lXoFR20EZsJfHC93xxU/5E3csCDzG/egcDe+tiYhlb8GR5HQ1QEH2wB4+BNsg
	 sblWtbGKC04Qc9tUDumq5Qu1oPxtEFJ4aFua3YHoFI4Yn87I9DW7IaCKHbhmQDR9/M
	 eZuwXL1WbRGrA==
From: Bjorn Andersson <andersson@kernel.org>
To: Bartosz Golaszewski <brgl@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Subject: Re: [PATCH v4 0/4] firmware: qcom: scm: simplify code by using classes
Date: Wed,  2 Dec 2026 21:03:34 -0600
Message-ID: <179626702985.392760.15055897997360743245.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261102-qcom-scm-code-shrink-v4-0-21fdbe876883@oss.qualcomm.com>
References: <20261102-qcom-scm-code-shrink-v4-0-21fdbe876883@oss.qualcomm.com>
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


On Mon, 02 Nov 2026 11:18:51 +0100, Bartosz Golaszewski wrote:
> There's a pattern of enabling the clocks and/or setting the bandwith
> limits before performing an SCM call and reverting the above after it's
> node. In all places it's done unconditionally and can be simplified by
> providing appropriate classes. There are also a few places where we can
> use __free() for tzmem pointers.
> 
> 
> [...]

Applied, thanks!

[1/4] firmware: qcom: tzmem: guard against IS_ERR() in the cleanup handler
      commit: ee7f232bd892dfaba6e234a0a20e6e3eedbcc2a4
[2/4] firmware: qcom: scm: use __free(qcom_tzmem) to simplify cleanup
      commit: 30b5119e513f382e46863d5fd295f4164b681103
[3/4] firmware: qcom: scm: introduce qcom_scm_clk class for clock management
      commit: 4c57ebf81101154c61215cc8427e14d9f396acbf
[4/4] firmware: qcom: scm: introduce qcom_scm_bw class for bandwidth management
      commit: ea48f27942e0605e0a451b1164e2d60c1870245f

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
