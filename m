Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798650408;
	b=RI2Cj5X9StMOUBpz1jx/mE7CUVZPiuvJAHKCALd+k2elRkbbKy+Tw0F89zFbS0PbhDzq
	 lCplmYU+1DO8jGTEala/gsklgCmUewboO0x1SWcK+7YQK9M7zwwqCnmXaljvN+65JXNF8
	 NhieCXcaLCXeEFNAOwojtRAq4ZKQIU716rjms2DJTo66P/ICVOOSB+xNOmYC0/rldOrgb
	 c0dQowzViLfqFYpIVvGv++s4+PrtNTyFR+4cGFFfmpT3ly0H3PEo8sORBW2Ie7o/HNrKB
	 Gwyrm2PYMWF7cMoReRprUsdoqn0RM2SkxU3no41soTYNInIvIQoAbIL8r3uyryz/CpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650408;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-ID;
	bh=CYJIqb3E/DyKK4naMScPCnNwGN4bpL81LV/S5aSxueo=;
	b=r0wbm+n8MQT8Vi2U0hKZwaYvuEDQzCUXKTb38ZZ5VBhr6xgFlDjZ3s1gxvVI14GkydJl
	 gB8QsuLQ0BN7ygsRXDkVdkgO072pL5RmvhbpD18rVrG5UuiYYJpzDiDfgttOLYQoQRCt3
	 qItPEXCtr12YS63LY8SEj8ijCjicTwK6ilY2K8N6//e96SJ/6xTK9u0HbhjraO8if3AqR
	 fXxDqaNALt7mQ7XkQUBfGYih8IDxwE7mn4eu1Fo49uAg8T35gRC8ieb2rdCcxqwc1xmOX
	 Uv1hQw+OBtvL4r4GatNmVZ1LqpKjdwpeTCY0R/lH1+lbtbFlRm0E03Wps/22pN6BDtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lu1ZlVum;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C397D606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:06:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lu1ZlVum
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB7961F000C2;
	Wed, 30 Dec 2026 17:06:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798650408;
	bh=CYJIqb3E/DyKK4naMScPCnNwGN4bpL81LV/S5aSxueo=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Lu1ZlVumatMKEfPd08kyY4Az9Yv3EjyyDooTAXP1ZqfAkWtYL2veLOJTs+hBI1N5r
	 36OW8xgK719hISR0R6NSq9jg8TJW01TrXOJ+sERGxPNQwV2pAr3BcGLRQAuj/x/fNb
	 +wl33KI4iGbOECHGOZiXaPxNmJ64ezqr2O8gEK6qBsRZxmFAMY5f9cfd7GOGoL8yuC
	 mvpJrTK7WpbR7lpZJ2YxWpS9PWjYT1TpslSakLyPZKWnhqORmq8qXcoNMlwDqSxy4A
	 j9/jlZoiQ2HhQMbilgjRZM1VnWqZQyA9LtEPN1EbVoIii5I6eo8mOCVBW8FlbgNnhL
	 M9iWIZL0JujZA==
From: Konstantin Sinyuk <ksinyuk@kernel.org>
To: Li Sheng <wirsbf@gmail.com>
Cc: Koby Elbaz <elbaz.koby@gmail.com>,
    Oded Gabbay <ogabbay@kernel.org>,
    dri-devel@lists.freedesktop.org,
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/habanalabs: fix offset + size overflow in
 validate_export_params()
In-Reply-To: <20261222051820.2519693-1-wirsbf@gmail.com>
References: <20261222051820.2519693-1-wirsbf@gmail.com>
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
Content-Transfer-Encoding: 7bit
Date: Wed, 30 Dec 2026 19:06:17 +0200
Message-ID: <179865037701.78660.4389923878172098943@kernel.org>

Hi Li,

Thanks for the fix.

> +	if (check_add_overflow(offset, size, &end) ||
> +	    end > phys_pg_pack->total_size) {

Looks good to me. Keeping the strict > here makes sense
since we can export right up to the end of the allocation.

I also tested this under QEMU/KASAN with a mocked four-page
buffer. All ten valid page-aligned ranges worked with and
without the patch, including the last page on its own.

Both overflow and past-end cases returned -EINVAL with
the fix in place.

I haven't tested this on physical hardware, but given
the scope of the change, I don't see that as a blocker.

Reviewed-by: Konstantin Sinyuk <ksinyuk@kernel.org>

Thanks,
Konstantin
