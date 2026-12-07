Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677768;
	b=sD4ViBORSOCBJezstAYugpgRSJGIA1Uv3cGOi0YU2hwG6h3FQx4cfxaMLbhD+upopVrl
	 XrEMckO+K41+r+dQiIv9Ftvo9PFjwc2H7Nqzw2MBfZQR3lyK9GAwkhpPhQphl86hbuXtY
	 PK10jBo9ARQdJ81+B5mgpnSH7tMhrcIJsfFyrSyek5KFsnjJH89ibzs4ryqoEsaX1ZiSZ
	 j8qiUdlFli7k8vTT1LlpjGb6+GCgoXulSVccp4d5tu7aBd2UL4PVLiIjw3A2DpbGQqqHZ
	 kRNgKhAxIL0qI/A8eJObr5Hbi1jvB44B3A69NoVqwIkiB9Npv5qRzKO+ky5n8U+1Czw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=d6DZ8kYLf+ikO710dp+zAFg3Y/+DYYOjExy6qVsXzEQ=;
	b=S8P8h7Ms7Qge6HfD55J/LJvraFTGdb45duIhgRzq3XfJiT29XqvGN5iGcx8zcu4BnESZ
	 sX1Rqjo7BdeoDWqzTjRnR3EjJNZASZ2nGE42GyvHCU6Yht8wZrZydatacsNnUXDelsPGK
	 1/DnkPshn24KpL4jyBMJfDXOxAx4W/qiuze4j53gAnj0l7o9pNCSYG+osOYaZccJgYBGb
	 bfEwOx0smK3GHF2W2tggwZ9GGb7sNZr2QoZWX/x8nBmfe4cziweGF24HCp1g6S9UQD4LY
	 HTAmw5xFpd6kL7LgEdrq0Btzb3GNcYOs+y0ULuVGHK+HmqFydwRHAmlCwMujqH2CMpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=aA09cN2w;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BE31606A31C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BE31606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=aA09cN2w
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-170135e43c7so353877c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796677766; x=1797282566; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d6DZ8kYLf+ikO710dp+zAFg3Y/+DYYOjExy6qVsXzEQ=;
        b=aA09cN2w69IMYhGAdRHafZy5yePEiwfJh2orYf97mRaieNkApeB1PU8qepZqj5Jwyv
         WbZcx2FEJgUhsbuOwSyUeYNdSSp0RqxBszYSkMG4zprUQBHjPBZbK617OMcj8HRufy3P
         yjFICA6lV/CMZgCZPXB95rlCxvXVjzNLnCM/WdUocNVcFtHUF09jUhCizVEnwiVzGFeC
         WnJLqeQytdp8R/HoKkuB1lnmJ4BNVD29hogp6rhcmdJtQ91pwQE2chl+itfWy4uOduxL
         mhaBJEthWDeR7m1CP0SFhtM0QP7gCGmXyjgx919eJGebTSPGYrtUBxwcX52ryd62DS4+
         1ljg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677766; x=1797282566;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d6DZ8kYLf+ikO710dp+zAFg3Y/+DYYOjExy6qVsXzEQ=;
        b=Ynkm0tql9YBy5wo85iLs2aSi5gZXpCdJOhpcYQhzHYsxe2be7fYWSe4uJhUu+R8wac
         qb2ntR1OFiwItI20jYlQ+nDBZpaTAp/0/a/Gxe0sIjCHQ+LRWP0sj+HG+0g3/XMuE2QO
         U5TdkVwHGzw4mkLPREqAfzFdHFpiEgYqsxUpbbczwse7bQ+JKinX8rYu4xh3q9a3YPWO
         jH5gPoVvCIkPVMiNXqMQlwMrJojUMkFol4J0TQaGKywIMVIEu9qujePSj3cNqsYodC/R
         OYB3tlTuynvcHJip0tZ3lsOK6TcpNBET3VpN7sbwj3Bq36iiMTpcebMbc1eE3yfzSjzF
         r/1A==
X-Forwarded-Encrypted: i=1; AL+hErGqufucOXGJk5Yk6vlAxoLvq93cINmcAHCfpVhCzab6C0OMkAbTOb85nZjxPFlYgvLY+lruvIjDQ1Mpk3w=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0US7edS5sxi+Qg7nKIVSO35XQcd0mvUKTptd0k4z9GFR+e4kq
	JK2A5PR61aoQ/4D2zs/C96NxQ8AFryTtYe6AtAgpNzdOVkRtdd4izKHuA85nkslZdBc=
X-Gm-Gg: AZFdTZc0NbdJH5N9Y0OHNMz9sDTTe1wcUl/CaHJsFAe6GTS7uHZJ8AgEWA4ijNCgRvJ
	62eXYtEEVpkhwBa2We1kJu1yciPMT9YXcnQ5CNrgXTODDsjGggHBGzsLUTCcKVUKqfXHM/yWrCz
	CBzbboHbBOxjWr+gAl9RFzeuwish8PcO9YggIERytpFbOeJZFftSKG3b+wmGp8yvi0c5L3QsPbP
	SUvrfLOc9+ZFyg+dbirKobDWZOIVwpcWJw8q3od5MDwszMRfFodaRe5nFyYX9pCeNtIDTrYI1VJ
	y5IFEhhWL5Lc+qO1Jk5Kop0AKCb9ZbzimsNb2oj04yKsr2KvgiPL8ZZj8DeLEi9EgK5qPYduryv
	YrzuYAWoib5DIcuYzQGzLYTHphwOVDgwFEh5kTuBV5CW7B9OuMmKj1FQSGrlkPDeXhc7rekXnBz
	EMsjI3ZF1u5SskZRsZ+wTt3uN24QELIO175983rgC1PskjvdjMRiQfqgTvnlBQVeC+/9N03h6LB
	T2lLusleu7d3kQqTveV8fF15Xqy0KTa+6O/SC+gV8VoNDMMil1mLniISe1wQHE/HY9yearIkIW1
	wxLkg+UT6es0/Ygude4YOwDwJ74LDWFbVQatgduAbFiFNBxjmZh3g5WW5XiUCgVWmEoaEkIvz3s
	zbxnIE8aDlLpRNRhXPn0cJob3nrM1v/4lp3UrSPTl9eoBw8c=
X-Received: by 2002:a05:693c:88c9:20b0:386:a0c0:5e59 with SMTP id 5a478bee46e88-38752127c2dmr13169215eec.20.1796677766194;
        Mon, 07 Dec 2026 13:09:26 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875226fa94sm42092666eec.29.2026.12.07.13.09.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:09:25 -0800 (PST)
Message-ID: <b15a186d-93fc-4eb5-81a0-63b6ad3b35ad@kernel.dk>
Date: Mon, 7 Dec 2026 14:09:24 -0700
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
Subject: Re: [PATCH RFC v2] io_uring: add support for copy_file_range
To: dahankzter@gmail.com, io-uring@vger.kernel.org
Cc: Christian Brauner <brauner@kernel.org>, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207-cfr-rfc-v2-0-03a205e9c34e@gmail.com>
 <20261207-cfr-rfc-v2-1-03a205e9c34e@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261207-cfr-rfc-v2-1-03a205e9c34e@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 1:56 PM, Henrik Ma Johansson via B4 Relay wrote:
> +int io_copy_file_range(struct io_kiocb *req, unsigned int issue_flags)
> +{
> +	struct io_splice *sp = io_kiocb_to_cmd(req, struct io_splice);
> +	struct file *out = sp->file_out;
> +	loff_t pos_in, pos_out;
> +	struct file *in;
> +	ssize_t ret;
> +
> +	WARN_ON_ONCE(issue_flags & IO_URING_F_NONBLOCK);
> +
> +	in = io_splice_get_file(req, issue_flags);
> +	if (!in) {
> +		ret = -EBADF;
> +		goto done;
> +	}
> +
> +	pos_in = (sp->off_in == -1) ? in->f_pos : sp->off_in;
> +	pos_out = (sp->off_out == -1) ? out->f_pos : sp->off_out;
> +
> +	ret = vfs_copy_file_range(in, pos_in, out, pos_out, sp->len, 0);
> +
> +	if (ret > 0) {
> +		if (sp->off_in == -1)
> +			in->f_pos = pos_in + ret;
> +		if (sp->off_out == -1)
> +			out->f_pos = pos_out + ret;
> +	}

Let's please _not_ touch f_pos at all, it doesn't make any sense for an
async API. Both conceptually, but also because it can race with other
users/writers of it.

And then the usual complaint on requiring io-wq to perform this, but
probably not a huge issue for something like this where you'd presumably
do larger copies.

-- 
Jens Axboe
