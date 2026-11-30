Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028610;
	b=Z8oefQmPvXORi7lup0TNGfl6y90QL71Zquv+P0N28BchMBDahe+HmpAYzOXcEmXGNQCc
	 GzNqz2N5kF2lNyL23SwWz/t7fbF8Mbs1TbVyoYuBZHoiDdDnaaS5SWbnar0Y3tpTOPVkh
	 ajxbDMb8ZmOkRkh8kiQ6JGT3wlJFEQze/p0Bv8/GszXe+LSSca3W2c67TWUi8rac8VCRI
	 CEPMIbh8z4ErxN+vSNyf0Y7rlaj6YriMKw9J/YEpFf7Rnb4WHHpS+YIzkskgbB9eL277Q
	 qkBo2aF4T3KOMiGVHpcEX9eoVr/UoOZHQ6sg1DiBykD41oX+A6Bcu98ChBcnmwxD/cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028610;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+wMhG2frHQSPR2/bTF6aWquaCLsAcdikYnUnpSu22Oc=;
	b=xiBEK9dxBWV1RdLuc9G/QVm8CvTUJxRs5jARPpH70jvApHDS1qrMacsSU90lfRPmzQqk
	 dmoaBMed6FuElRlUaAPxTRMfGmJDpTyMFkXRdZV0aFsLWwY7OTdVzjVEhE1atu9Dc8vzb
	 b1ch8hzwtwkT7Sub6/UEXuR2a59d6Y7KzBL40ia+gEfbSI5RE7seObZ3dbVGLqPbePLnl
	 tkPlp0/ZarlHc9zb354b5U6eSAVZhPBUvm2vq7cbSsZ6UT9MLlgoShODOqOtX34Ri+IM1
	 NdPNSYSsE+EhCUGTb7iOCe2CYdFMBcit0ABQkLShkEHdsT6pN8wZfDHfkm07Q9CpBXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OikGMlpQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 062AE606A31C;
	Mon, 30 Nov 2026 08:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OikGMlpQ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5A0221F00897;
	Mon, 30 Nov 2026 08:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796028609;
	bh=+wMhG2frHQSPR2/bTF6aWquaCLsAcdikYnUnpSu22Oc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OikGMlpQwKs/0waEHEbVfRQYGDYd/pMCD2nF6cPn2yAU4/j0moL08eMl2upobwYfl
	 OxkSqjBn+2hxf+bO+3MT4cqEiNVWbGATfs6X6fy5fxOdFa18UW1Y3zpxNNjATtMj8/
	 q9I71Xbu3kObkveUmlHvSzBiIHAyJ0Bf+p+3/w+s5UQEcDdrTk1BVbF4wt4y4IW19V
	 9qnn+B+fAX5+3fqYnNaM3Ns8mOcvGup3dPMx3pzmCeq47nvXjiqTA0/9n2fZJNIqKv
	 Y2Wr/UMjCEC4tQmjx+IIAAogsiKomI7ecfMq+u8MAWav+uiR90PZ0+vwuAV99CKXFf
	 m6RkeUv6or+Wg==
Date: Mon, 30 Nov 2026 09:50:05 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Subject: Re: [PATCH v4 0/4] firmware: qcom: scm: simplify code by using
 classes
Message-ID: <mqjxhnqie77aqgpiuunvvgsdgczowp23oybmhjelmefnjrstma@w5cj2epcj6ua>
References: <20261102-qcom-scm-code-shrink-v4-0-21fdbe876883@oss.qualcomm.com>
 <fcocwofapa7sfuzobdrhyx7dfw7lwxozlikptnnrrk2huc3iom@nflswbjbknea>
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
In-Reply-To: <fcocwofapa7sfuzobdrhyx7dfw7lwxozlikptnnrrk2huc3iom@nflswbjbknea>

On Tue, Nov 17, 2026 at 09:32:13AM +0100, Bartosz Golaszewski wrote:
> On Mon, Nov 02, 2026 at 11:18:51AM +0100, Bartosz Golaszewski wrote:
> > There's a pattern of enabling the clocks and/or setting the bandwith
> > limits before performing an SCM call and reverting the above after it's
> > node. In all places it's done unconditionally and can be simplified by
> > providing appropriate classes. There are also a few places where we can
> > use __free() for tzmem pointers.
> > 
> > Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> > ---
> 
> Hi Bjorn! Gentle ping. This has been reviewed and has no sashiko comments,
> could you now queue this for v7.5?
>

Hi, another gentle ping.

Anything I can do to move this forward?

Bart
