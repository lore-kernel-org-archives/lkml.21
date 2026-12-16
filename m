Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435747;
	b=nmkFiU0qy1GKXWPld6HF+8xoeU3l53/cj07GR3W0ZYjBZWjS0n0svN5JgLC97LF/++u2
	 zXeeozXotO0nSWOK2uIUuQOY8xknU0NQQrH/srRXYuZFAnJCFaJDeJ9oJKzvgIq3CmAHw
	 2CYPURr6vK4Zjp/Hh7T+i39RFYgI5MnrVJxuOEuhEZn5NbOMqDja4HqaLdoxqnwVXKvhK
	 NPsgMI4u4sIDOu/1uRUQ3ZE7iEhUPmCdrwdk9WaNYWqcY57Um4R/Bjnn7Oa9eS7mWJOIm
	 6ZMk7IS36jruJppw3BxTpJiTx3bi7PlQ/ZzxdxuLRdjFY5frPXnWhX15PjKWbTQiNvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435747;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=TCHIUWCziZziRMKwDG1raPYEvcRLUTh/umnFv1iCBWk=;
	b=j+nymLnNT/i5+v7edCsINAUyAmoTqdNK4d8GdlujU2/feGh174jYUpYK483QqFENR34P
	 45mVmZVzzT2s9IopLzI429dURPq6eEtK0cSAI8iNacKk1f1qUPvPpStYwB6eWj1u+Bhrq
	 UkhqykNCq6T3N3hv9cpZoaHqZuCINItV43dgzHgs36Q4JwH8NywlBqmiUiRf6db6mK9KD
	 DX5iXmUJprHTCOqgjYxn4XJ/kpiKMPhVLAB8F9O5IZUmsLjX8HMBWCCFw+pyJlBTfsWQ9
	 IgCi7cSF3pAimelPA4oyR4yzNz9YU/Qzurh9d0+/iL9B4D+Hf2vgSqxL5m7RCIUJMNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=dCLJUQNx;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=LcQ7CNE2;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=b9A1V8SP;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=AtU50F3q;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D59606A326
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91D59606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=dCLJUQNx;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=LcQ7CNE2;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=b9A1V8SP;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=AtU50F3q
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 3BBA4220B4;
	Wed, 16 Dec 2026 15:42:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797435744; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TCHIUWCziZziRMKwDG1raPYEvcRLUTh/umnFv1iCBWk=;
	b=dCLJUQNx4Gm7+oe4Ahx9gKDRd/GxcHIcbQBc5TJgmpfuh/tsTNpOFIznDFE/QL7Wb8RwWM
	NWay7EPnYb2umFBBUL7tEtjmEkqIWcbjknGUaeLJQl1PtJxYP+TrLtL7rRp7qGFP3wotL6
	Y2dfnP6g6OQhsiPt2YvcewY+P6aauzk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797435744;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TCHIUWCziZziRMKwDG1raPYEvcRLUTh/umnFv1iCBWk=;
	b=LcQ7CNE2EIB6NiCOYFqEbtPRWDhUxlF/eJoFS2PehPpkA8ybwGNSj2lFvd3aY4PTHl4k8d
	5loGmvyZbPSTN0CQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797435743; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TCHIUWCziZziRMKwDG1raPYEvcRLUTh/umnFv1iCBWk=;
	b=b9A1V8SPnAqyddU77LQM2G3D1S6BlfW0JYsZSin4y4Gd1QcP4B6NKFIdVzs+G+jdJKA1TT
	Y7pvgXANrLRVk8OJWQag2Yi+vSgtePjx1n7sC9RjGz2OgFp/Qu/16NdXYTNDucz0NIntUj
	Fsy0g4EoxKTxATcifEi2fUkky0e/GWw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797435743;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TCHIUWCziZziRMKwDG1raPYEvcRLUTh/umnFv1iCBWk=;
	b=AtU50F3qc1krLPtqxXuqYIrcg4lMQ5fhPUcT+ZjCLAyla3DGgajn514X3liukXAfLrIjuw
	zoiuvjYBfPrr7NBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 0407513408;
	Wed, 16 Dec 2026 15:42:23 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id UA1BOl6xImtwbwAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 16 Dec 2026 15:42:23 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id A0CBA13D9DA; Wed, 16 Dec 2026 16:42:18 +0100 (CET)
Date: Wed, 16 Dec 2026 16:42:18 +0100
From: Jan Kara <jack@suse.cz>
To: weidongw@illinois.edu
Cc: Jan Kara <jack@suse.cz>, Al Viro <viro@zeniv.linux.org.uk>, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] udf: Use the parent's generation in connectable file
 handles
Message-ID: <gnzjgrbxskbpqvmc6i7enyjlzw3vermqeautcpgqdpqaixo4bz@urncxxy73fzq>
References: <20261214-kbug-l3197-v1-1-abe41dea0759@illinois.edu>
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
In-Reply-To: <20261214-kbug-l3197-v1-1-abe41dea0759@illinois.edu>
X-Spam-Flag: NO
X-Spam-Score: -12.80
X-Spamd-Result: default: False [-12.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	MISSING_XM_UA(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,illinois.edu:email,checkpatch.pl:url,suse.com:email]
X-Spam-Level: 

On Mon 14-12-26 17:35:25, Weidong Wang via B4 Relay wrote:
> From: Weidong Wang <weidongw@illinois.edu>
> 
> udf_encode_fh() stores the child inode's i_generation in
> parent_generation. udf_fh_to_parent() checks that field against the
> parent inode's i_generation, which is the per-inode i_unique, so the
> check fails with -ESTALE whenever the two differ and the parent of a
> connectable handle cannot be resolved. Store the parent's generation.
> 
> Found by a static analysis tool.
> 
> Fixes: b0b0382bb490 ("->encode_fh() API change")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>

Thanks! I've added the patch to my tree.

								Honza

> ---
> The fix and the changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
> 
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=1): fs/udf/namei.o; no new
>   warnings.
> - checkpatch.pl --strict: no errors or warnings.
> ---
>  fs/udf/namei.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/fs/udf/namei.c b/fs/udf/namei.c
> index 42d000fe9d6b..c6c0f1c55daf 100644
> --- a/fs/udf/namei.c
> +++ b/fs/udf/namei.c
> @@ -999,7 +999,7 @@ static int udf_encode_fh(struct inode *inode, __u32 *fh, int *lenp,
>  		location = UDF_I(parent)->i_location;
>  		fid->udf.parent_block = location.logicalBlockNum;
>  		fid->udf.parent_partref = location.partitionReferenceNum;
> -		fid->udf.parent_generation = inode->i_generation;
> +		fid->udf.parent_generation = parent->i_generation;
>  		*lenp = 5;
>  		type = FILEID_UDF_WITH_PARENT;
>  	}
> 
> ---
> base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
> change-id: 20261214-kbug-l3197-20980cb3306b
> 
> Best regards,
> --  
> Weidong Wang <weidongw@illinois.edu>
> 
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
