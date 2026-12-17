Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518771;
	b=CAwDJVc84G+fxi8aRJJyOTt+67gslmGjWMApOp5HIY1fPeVXbLslLL4grQqdOhiJztI3
	 Oj6WOeH1+TOQRDblqq1pMlZDXxkJoj6PIEOM0giCPhzEdR2Tv9FCtbRnU7d6x5kOrp8w1
	 lp4ZcCVlmWtT7vUQC8Sa8Mgi2etPMi3qIOZaCHSRbpgryC4stLcxXO2l0RvQ1oj8haMfj
	 uBl9kYcq/ZKSYFhRKcQSuOvJ6XvstYTAnAjqYu1tyxeVv+Kk7aXTRU92oAlZthcUCCcLg
	 8Zo4972KF0wVAiFIWID7v+mJhSEk4suvj6Lc14YsRriSWm5CcqMSydbxq0BamDcwnvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518771;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=+h3MxrJY8ID2CNFeLVIHFzFM6vJEFJRZfitG+u8BauM=;
	b=rkVa4dCQ9UgZCvQSMyUi1ggqpQ63yDy+S0mzer5EF5tmBcVF3GZgfFUmFQtOmX1LwiFM
	 8bprhubBJ48WA8Mb0pEXN3e3Y3yOhwpLAO2UVVfaRdBqmtEG5oWBFxl6tDfdnof8F6+TA
	 1eKwQtGLC8k+64iz4rprX1W59Ob/IlsYN+uEwQ3pgkO3UMMSiDCdp1BlKd/ikUWGTDWQu
	 HeA3Nf/nS2WAYiu6vd4krCdHVLsB0fKVpiaU+jrCITRGtdCX9pY9Gzswdm6HV6I/M9bGm
	 X6pg7Zx4mxZyccGUtHc41dlvJYzm9Exb0pCRUFV8FfA3P+87BioaTrW0fMZhMVrZLiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pTMvjiRP;
	arc=none smtp.remote-ip=95.215.58.225
Received: from mta1.migadu.com (out-225.mta1.migadu.com [95.215.58.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D24DD606A332
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D24DD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pTMvjiRP
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=l3RJrCuvjpcHrGpmZPWCyU593lkj8lI7qdDcRx3OsTE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797518769; v=1; x=1798123569;
 b=pTMvjiRP94TVwdqDRgBdTxr1HrsFrWHOup+1uoe+0Hq6ZLC7cHVn7cDiK5+1Jt+PA5x8b6Ot
 W3gFJBmkenslSDbaz0sGucKQ0D0cIwpOFkbDnMtCsW1tetvgyRlzF+RsA10S83WCxAtXXP/YNvD
 T7RlY60HpWvZLvQKniiYQ6LE=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 66ec19ee5874bc3c;
	Thu, 17 Dec 2026 14:46:08 +0000
X-Mizu-Trace-ID: 66ec19ee5874bc3c
X-Migadu-Flow: FLOW_OUT
Message-ID: <691d1a3d-3fd4-40b8-b6ce-a76b45c2784e@linux.dev>
Date: Thu, 17 Dec 2026 15:41:38 +0100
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
Subject: Re: [PATCH v3 10/11] soundwire: amd: add ACP7x generic bandwidth
 allocation support
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, Sunil-kumar.Dommati@amd.com,
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com,
 Mario.Limonciello@amd.com, Poojitha.N@amd.com, deep.harsora@dell.com,
 Richard.Gong@amd.com, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
 <20261217111601.3595292-11-Vijendar.Mukunda@amd.com>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <20261217111601.3595292-11-Vijendar.Mukunda@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


> +		if (mstr_prop->dynamic_frame) {
> +			switch (curr_dr_freq) {
> +			case 24000000:
> +				default_row = 50;
> +				default_col = 10;
> +				break;
> +			case 12000000:
> +				default_row = 125;
> +				default_col = 2;
> +				break;

dynamic clock changes with a 12MHz base is interesting... I think
there's been a consensus for a very long time that 12MHz implied lots of
inefficiencies in the bandwidth allocation...to add clock changes is
pushing it...

> +			case 24576000:
> +				default_row = 64;
> +				default_col = 8;
> +				break;
> +			case 12288000:
> +				default_row = 64;
> +				default_col = 4;
> +				break;
> +			case 6144000:
> +				default_row = 64;
> +				default_col = 2;
> +				break;

no 9.6MHz?

> +			default:
> +				dev_dbg(bus->dev, "unsupported clock frequency %u, skipping\n",
> +					curr_dr_freq);
> +				continue;
> +			}
> +		} else {
> +			/* Static frame row and column are provided as a pair by ACPI. */
> +			default_row = mstr_prop->default_row;
> +			default_col = mstr_prop->default_col;
> +		}


