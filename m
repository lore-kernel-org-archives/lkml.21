Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250403;
	b=PYlKUyV2wkoOUXMdZ2BzRgXJTuDMgc2bm/PRJJXP7atcZJhd/fBxMiHRapVSkxrxTlKv
	 kX1ZsqSP+Z5iV+eOcpc24+P8vQgDbnkFYv+yhFvRQVrb8ke+7WiTTG1vRTDIqayqhoz7P
	 vPsYFSgzYO0YXwGln9Qo1grqN2mvn+f5KjUA53ZQbtYH8PJ/im2TPHNb+sXOG5VbKWECd
	 P9uQvAL1XmRGy9VP4hKKlkXvf5kh84Owf/XsT9N4mEZyTTr0s9+1docMqoakgox7zJuRw
	 DYWkzMQK07scV8xNX/kL3oCOcFN0xm3Q5Jm2oerCWEs3fx5yjxAcSVEQ+ig32oLZ4Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4FqqYzmCs8eULXp0NoebgVhIA6Dcc9quxG1/VY0mldo=;
	b=ak8ZArNa6Ln3PgQaso1jgElzWrZQ7jFwin1mhg735nYmL83pfpJON8zS2gdMAwhOqhrn
	 gCjNxs590coHQ5JmRq7oomDQt0hJasXjJR3uTiKBLfbhRf+Tibuo8K37NFtJ5Un5SH/Fb
	 4KkyZQZT6zHP1Qp40CZzCbfc9YgTGxtTrbnnsRQFt0SPY6xi4swLU5E2rJWCePf7bAJ3r
	 eTzHi0nnNNDGnRGoTXniGjK7reQw8QzgWGMWlBg68mm20YUyE+pu7gRLHj33LUQ9IMaPr
	 ZNLD/9UI4DhjSR40Ms5Qoqmq9+0WHFfgjLEBg8knocBP+IReC60uElHmQpPbwC/692A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kIatYdfE;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66061606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:13:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66061606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kIatYdfE
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1d97764b4so506840a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:13:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797250402; x=1797855202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4FqqYzmCs8eULXp0NoebgVhIA6Dcc9quxG1/VY0mldo=;
        b=kIatYdfExv1WJSpF41VVPRi/MdSnxivoE06VyAfxoOuax7jwiqtCi/ICCiI5d9pCyT
         0iL9iwl2yfuEGnF4+XYno91O29EB7qqolup6++epsWSrKGDcoVMUSyBHBgFwV8hCTxha
         XaPucwZxPj/C8fH907mqyaPoSvW7Vf9YDiUfBpVwdwoAzNesUEUmbW7KEzoRQHLaKHv5
         fP0nkfF/McDgPwQNk7ro+h9/6czHQGJ4qslB8m+ndXvVGEPAKzdPqUbk5KQUjQQ7t9UN
         0G1e9FRAWEinfbFBkER3c6SMpgU06LbAc+cnb5b0T/pRgD3Wz7kbSQxOA2rV+dhXmf1v
         uq5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797250402; x=1797855202;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4FqqYzmCs8eULXp0NoebgVhIA6Dcc9quxG1/VY0mldo=;
        b=l1YE9E9w8NfJgJk75QBX2H4bClkzgF8tJD/Z2i2HeIhnctnyy933SkYvfUDYtZ9IYG
         xNzocCUNgZSHi+x03s4nrnsMtESFd1eTsubFhkkLDzPKK+Eum5xIaLQ4Ia/iNasOgf7Z
         agxyc7Ivhw00ZDJ2Wdp7RBPEKoWeVkA5rBga06sh5BzEGvZw+hgBJd7fuCxoxfCd/dBr
         1PPiWKkbEkvbC/vsRWiqF7G76CkTVxyEyJ3/FI7J6+IIFqSEXzsLJbQViTyrfzG2frwb
         cgslZg45vgif2A5dhxmDp0ip4qu6nZtdlu1HUBtdpPyixuyrJ9s4CdodW5ZH4AepV2Kf
         5atA==
X-Forwarded-Encrypted: i=1; AL+hErEun68xRffZU5hUMt7Qk37W8Zx4HtQb7bJLXMhglnX6CSNEn/GrnmarS68z2mBNLV4vmw0v/hZmij86RbI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCEKsRvTwCvgwT1CKl3+i1bJ8HPCIXDfHPWuioRGJ/sEo0pJaC
	EL0fODgy9WccUlyuXNsbqXhPtaxCYEPaRguybS1crXnStW+ZFdraIjeW
X-Gm-Gg: AZFdTZch5Y7XdR1oJyod0ZYDc1zm4Vu7xmXKQqNMig89m2KkG4gz0CsjkiMjlwGvsEt
	AwjH7EApf3NFpEe7pJBhscs1bxuuJNx7w/WwGiIiHyQOo2AtzCFe5t+TNCQ0FKhkgF0iJr2OyUa
	3BGB4bc5vhVmuEQMlIjDwetSUDGdKoCVgmm0BDclmr2jdrZR6O9sRb/97Jf1W+dmygLuwKIdiH+
	BU+cDsnwqlMDcStd3/otwYL3Qlh1ub2CSsHF2slRMqxahxKF9XG3qWYSBkneRQEwSxw/MuZBEtl
	rK8LdWbOSzTeBzDRsGMFo5nD2fdzo1sCS+Al5hKubzsGu5VQG55q2+aGzD1aNkT4OWQJFGbgSat
	LuY3cF/K9mkhtT5MaaE7UF2OCTjR24LysOKkexDOAErwN2qLQVo5cp+G3/FWOUX1woAoSU3wGdE
	8vn82LVIlyUlk6BO8/BAQxs27Mt7pB+reSi9qdFX4o9J7iuqtB3sseB55va+MIdNxw1wlgnY2sT
	M4TG1icYoam94EIhijfkXlwTgCyPBldzxGgvNuPtrMh7QJ53WfpvAU+2zyUQbpXQLaYQVCNYpuJ
	LwRjGDlg6pKQbjrr0tF/ztSYbPbgg+oa29hNmGKg73lEj/tit108YMygVsT9
X-Received: by 2002:a17:90b:5610:b0:3b5:a3:442a with SMTP id 98e67ed59e1d1-3b8ea018905mr4952996a91.40.1797250401635;
        Mon, 14 Dec 2026 04:13:21 -0800 (PST)
Received: from X870E-AORUS-MASTER.kkp-group.com ([2400:4053:d960:1a00:3000:3b49:978c:47b8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8c6ce177esm16594589a91.13.2026.12.14.04.13.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:13:20 -0800 (PST)
From: Shigeaki Asai <asai.6265@gmail.com>
To: kuldeep.singh@oss.qualcomm.com
Cc: andersson@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	konrad.dybcio@oss.qualcomm.com,
	konradybcio@kernel.org,
	krzk+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	neeraj.soni@oss.qualcomm.com,
	robh@kernel.org,
	sophon@radxa.com
Subject: Re: [PATCH v9 1/2] arm64: dts: qcom: kodiak: enable inline crypto engine for SDHC
Date: Mon, 14 Dec 2026 21:13:05 +0900
Message-ID: <20261214121305.3289635-1-asai.6265@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <43b6eb8a-e447-471a-b304-f7052980d619@oss.qualcomm.com>
References: <43b6eb8a-e447-471a-b304-f7052980d619@oss.qualcomm.com>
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

On 14-12-2026 15:36, Kuldeep Singh wrote:
> Seems ice driver initially deferred due to qcom_scm isn't available and
> later probed successfully and sdhci-msm try to get ice handle but seems
> unable to get and device reset could be due to noc error in QTEE which
> might be causing this issue. NOC error details are usually captured in
> TZ logs.
>
> https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/tree/drivers/soc/qcom/ice.c#n569

qcom_scm was probed at 5.08 seconds. I suspect the ICE probe deferral was
due to waiting for the GCC and power domains.
GCC and the RPMh power domains probed at 17.05 s and 16.75 s, just before
ICE succeeded at 17.38 s.
Also, sdhci_msm remained at -517 until the reset occurred.
I don't know how to get the TZ logs, sorry.

> Do we have complete kernel serial logs? Not sure why qcom_scm didn't
> probe on time as it should be quickest to do so.

I have put the full log, re-captured under the same conditions as before,
on GitHub Gist:
https://gist.github.com/ShigeakiAsai/bfc1dc03ddeda4c6c97117c5ce683d43
Most lines appear twice because of keep_bootcon.
The last kernel line is the cpufreq probe at 26.06 s, and the warm reset
follows right after it.

> Also, looking at device environment you shared initially,
> https://lore.kernel.org/all/20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com/
>
> Seems only UFS storage is being enabled(in DT) and not MMC and hence,
> UFS-ICE will be applicable. But then i see sdhci-msm probe too whereas
> there's no DT added for MMC in the shared link.
> Can you please clarify more on setup you are working? Does it have both
> the storages? If so, which one is boot media?

sdhc_1 (eMMC) and sdhc_2 (microSD) are enabled in the upstream
qcs6490-radxa-dragon-q6a.dts.
In the DT I am running, ufshc@1d84000 is disabled.
The firmware boots from SPI NOR, and the OS resides on a microSD card
(sdhc_2). Neither an eMMC module nor a UFS module is installed.

> Please note, ICE works for the storage which is selected as boot media
> and not for the secondary storage with QTEE. If UFS is boot media, then
> MMC_CRYPTO should be off.

In this configuration, where neither eMMC nor UFS serves as the boot
medium, just enabling MMC_CRYPTO causes the reset.
If so, is disabling sdhc_ice in the Q6A DT the right fix?

Thanks,
Shigeaki
