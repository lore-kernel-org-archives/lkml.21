Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655652;
	b=3ZMb/rW93CDP0dHoUZGbEwNkiBoZ6ayRE+/MIJ//moviOnRQX2/e67UCPe5w0hufHU6v
	 Y/uQDiZyM5KV72NvZOh3KP4LpPWHFsyfsWeBzpBblayjYBA37BwCq0bHwiuiBmjCnJfXb
	 8xFPEoirsS2u3wnPRYoQHDj3zJx8hwdI7bMvawAlniSNT4V6+lXIlkyOjFht1++7b2Moy
	 dz07siMc1aD6CKPkXFUezgfQIMeKoiQSYTS/f6MK++bGvJQRor76JGNAqX6ymsJIQq5ff
	 ni5wdLFc1DUYTfWO07g+sf9GzB+wVTmcZdyEh2QMZZCqKRUiwM6hzDSzdgwa1NEm5uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655652;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=D5UwAZIlCTKixQxATKu7Eix7BjjxQblBgM/fo8+KbO8=;
	b=3Kz6W5PGk3RtsviTiyswGto/KdTkyKFmkXRJcwtHzq1xFF2qSp3btA3YXL62ikPPBMdW
	 eTsxeqWzbM8zNRcrV/ActU5LuWGYTyYKXIBoyAc5GdNId6KTutiovlJbYiFwXn1lDMal6
	 4dYS11axR+TYj0UigQhusncaq5odugG7ud68JT3hbrM7iGRnl1d/l/cNsZ1tgkEgpR/72
	 5cZwc/cp41RxFAjhrIsOx3Jk2BxcTB41G88RiLj8eQhBj/wiL5mbhGtzDjjUpkXGYyzio
	 4mQ28eKxRnWfbGRj0KuGD7IZWkLFuTvHgpdwsr7LPG11Z86n6oBiotfziC6m6WCxY4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mxxq9tId;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B314606A332;
	Mon,  7 Dec 2026 15:00:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mxxq9tId
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 150121F00A12;
	Mon,  7 Dec 2026 15:00:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655652;
	bh=D5UwAZIlCTKixQxATKu7Eix7BjjxQblBgM/fo8+KbO8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Mxxq9tIdUbQiQ4zLj6+H7kZxoP1V5AVOF8w85tJCloZQm7WFlz6pXjhFLuAKmKlZl
	 le/KcrYzPkvOjhBJvtAoHObWVGvuMG/D74ccHojMp5q0RYOxpoyl8dW5kKr4Ihze58
	 dec/kX+SORHCf85B9xeNAmH6Tb0M6StPMWkjbk8n6nmWBKAUOcUBmFuShTRiD17+ln
	 2s/BKcmuxHidtGFnYfVHXRyAR1wwvb/N2eVssMZ8cjlQhFDHlX8aBeLqxjIKbpdUU9
	 R6QSr06tKSAfkIlhnseuDLdtrdtPL0njJhgWX8cENff+CRtGoCQM2360Q+B0Izlerb
	 79id0EZ2h/p/g==
Message-ID: <2663c67f-fb7d-4f81-bf0f-014292d855e0@kernel.org>
Date: Mon, 7 Dec 2026 09:00:51 -0600
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] EDAC/altera: Check device IRQ lookup results
Content-Language: en-US
To: Alex Guo <alexguo1023@gmail.com>, bp@alien8.de, tony.luck@intel.com
Cc: linux-edac@vger.kernel.org, linux-kernel@vger.kernel.org
References: <CAAi4Z-dOp+TvmvtJbkepcFWVA9jsbrq00yd5d+LV86cizsc9vQ@mail.gmail.com>
From: Dinh Nguyen <dinguyen@kernel.org>
In-Reply-To: <CAAi4Z-dOp+TvmvtJbkepcFWVA9jsbrq00yd5d+LV86cizsc9vQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/15/26 00:45, Alex Guo wrote:
> altr_edac_device_probe() passes the single-bit and double-bit IRQ lookup
> results directly to devm_request_irq(). If either lookup fails, the
> request can mask the original error, including -EPROBE_DEFER.
> 
> Check both results and preserve the lookup error when unwinding the
> probe.
> 
> A similar issue was fixed in commit 47c3e06ed95a
> ("spi: tegra210-quad: Fix missin IRQ check in tegra_qspi_probe").
> 
> Fixes: c3eea1942a16 ("EDAC, altera: Add Altera L2 cache and OCRAM support")
> Signed-off-by: Alex Guo <alexguo1023@gmail.com>
> ---
> Build-tested the affected driver object with Clang 18 for arm.
> No hardware test was performed.
> 
>   drivers/edac/altera_edac.c | 10 ++++++++++
>   1 file changed, 10 insertions(+)
> 
Acked-by: Dinh Nguyen <dinguyen@kernel.org>
