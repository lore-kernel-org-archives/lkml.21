Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.121.94.186
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201250;
	b=ewx18HdAfoxTuCQnNfePFHkNYwLwscj2Myu0EOZGqmUakA6Y0gP0oR8kn1WcGOIVjMwQ
	 3I773N69kL3+ONXkNg1FwnfqIqkuTa5S0rVNtYpSsS1Y5OUh5tz5yhxpJmz7PAleo40k2
	 Iemh8sQHDMUc1314rqz7lQuuc78+Hiz5sf0a/Y83OiYmcwi95Ca9gxILgxRcsOX+91r+0
	 X6jgVcoHYhqw6ftfpuzfHEazwEwYYRhc7Iz8qHunadfS8EJ6wJcpiauQVM9NHD+xIy3S8
	 ZlRtOzUPvSJa3bbf1/xbquETxaQpzafoh5W5Mq/KRqEDNbTT9lJtUiBheJDevV9LZHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201250;
	h=DMARC-Filter:X-KPN-MessageId:Received:DKIM-Signature:X-KPN-MID:
	 X-KPN-VerifiedSender:X-CMASSUN:X-Originating-IP:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer;
	bh=p0T7vL1GhR/PBDNMWTl73PAtB4FwvlGf/Iz+wC0IsWo=;
	b=cEQEdgR4Wfm1g9FQQTDzgMjACpRHXX6ydwIVhgaxb/82AMBUu56RYVXLLEMtM78IZsRn
	 BrSLXz1Fj13E9QKJzLgL/dW+CH6CCk5ALfr7Aza1WAQIZlzg0/HYtM5JOOOt0GVkHwJUp
	 pDhJ7cfTrXlTA8uWqmUd5j9xaNsqHgGXAD/HsE6eWjnLiWmaCNMImPupLnU/rYgEcDQ0O
	 1np/tfQGlVdK+NzISyj/vNQduXnZwdT73dJXOPunoLIpKeJZTF2/XoN+SzIfsl1V0jnja
	 uT1J+tkk4y4LtLqF7vbGVhj46Cq7LnrxMbs83oukoiuSpVk30aMEOnj83RQvR1A+oTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xs4all.nl;
	spf=pass smtp.mailfrom=xs4all.nl;
	dkim=pass header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=uQsi7zbY;
	arc=none smtp.remote-ip=195.121.94.186
Received: from ewsoutbound.kpnmail.nl (ewsoutbound.kpnmail.nl [195.121.94.186])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D00FC606A32D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 22:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D00FC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=uQsi7zbY
X-KPN-MessageId: 4b2c8ee7-f745-11f1-b88d-00505699b430
Received: from smtp.kpnmail.nl (unknown [10.31.155.7])
	by ewsoutbound.so.kpn.org (Halon) with ESMTPS
	id 4b2c8ee7-f745-11f1-b88d-00505699b430;
	Sun, 13 Dec 2026 23:34:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xs4all.nl; s=xs4all01;
	h=message-id:date:to:from:subject:content-type:mime-version;
	bh=p0T7vL1GhR/PBDNMWTl73PAtB4FwvlGf/Iz+wC0IsWo=;
	b=uQsi7zbYc4EP51qJNDiY1Iw1XbJSm963aW4l8ESpj/h3C77zBjnXfHUkQvT/ssaY41Cmdhkbdczus
	 WKpp6Pu5P28Jg9pHMKE+r6KzO5htmM7mNirq39c9J0TUScw1n4HUWGrgxs7rH6PYGsKNGCT4yBrQSm
	 UhdT2Q08LKzjr4wbHQwtCD6uQMvTyvPu7nkS1KmMXwsxhsfCUytjbdMUX6Qvf9PAcZc/I3vyhGj+gX
	 EsEyL1d2VQtSZrj3jubheMZRynUGmTWa5vpafZN56u+ngMiyHVEgnE4zy8byR1sOQN/M+aodraoJ7v
	 qoeFNljebVBuuAyBwfWkLLl7tGGzWBg==
X-KPN-MID: 33|RiRkTpASu0Ou2LNmqHjR9M+D1zQYXAXVUsu5QFDliDUvRP0dNE3M0wj3CUyny0E
 cJ8YWD614r+fLJSIqPv8c5u90ukrk3ChFQ11XuU5SGeY=
X-KPN-VerifiedSender: Yes
X-CMASSUN: 33|+fY03toMG2mRQeXTqR72KKhocq9q2IpCuWaK/E4DXZyAsM9yMNwYK9XdDHjymZW
 6W7Z/JQrLi5jTP2xpDD9I0g==
Received: from [192.168.122.1] (unknown [178.226.154.85])
	by smtp.xs4all.nl (Halon) with ESMTPSA
	id 4b0b20f4-f745-11f1-92e1-005056998788;
	Sun, 13 Dec 2026 23:34:01 +0100 (CET)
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 7/9] vfs: don't return -ENODEV from
 vfs_lookup_open()
From: "Jori Koolstra (CIQ)" <jkoolstra@xs4all.nl>
To: NeilBrown <neil@brown.name>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Chuck Lever <cel@kernel.org>, 
 Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
 Jori Koolstra <jkoolstra@xs4all.nl>, Trond Myklebust <trondmy@kernel.org>, 
 Miklos Szeredi <miklos@szeredi.hu>, Amir Goldstein <amir73il@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261203035012.3171433-8-neilb@ownmail.net>
References: <20261203035012.3171433-1-neilb@ownmail.net>
 <20261203035012.3171433-8-neilb@ownmail.net>
Date: Sun, 13 Dec 2026 23:33:51 +0100
Message-Id: <179720123126.1596269.3817303597984520849.b4-review@b4>
X-Mailer: b4 0.17-dev

> -ENODEV is not generally an error meaning "the object is a device"
> and nfsd - the only intended caller of vfs_lookup_open() - does not
> benefit from knowing it was a device file.  So return -EFTYPE in
> that case.
> Also switch to testing the dentry type rather than dereferencing the
> inode to get the type.  This requires d_is_negative_acquire() as no lock
> is held.
> 
> -EISDIR is widely used to mean "the object is a directory which is
>    not what is wanted".
> -ELOOP is sometimes used elsewhere to mean "a symlink was found but
>    cannot be handled".
> 
> Reviewed-by: Jeff Layton <jlayton@kernel.org>
> Signed-off-by: NeilBrown <neil@brown.name>
> ---
>  fs/namei.c | 26 ++++++--------------------
>  1 file changed, 6 insertions(+), 20 deletions(-)
>
> diff --git a/fs/namei.c b/fs/namei.c
> index 2b5b275548da..e5f84988bff5 100644
> --- a/fs/namei.c
> +++ b/fs/namei.c
> @@ -4758,9 +4758,7 @@ static struct dentry *lookup_open(struct nameidata *nd, struct file *file,
>   * determine the type of file found from the error.
>   * -EISDIR : a directory was found
>   * -ELOOP  : a symlink was found
> - * -ENODEV : a block or character device special file was found
> - * -EFTYPE : any other non-regular file was found, such as FIFO or SOCK.
> - *           or ->atomic_open responded to __O_REGULAR.
> + * -EFTYPE : any other non-regular file was found, device-special, FIFO or SOCK
>   *
>   * Returns: the opened struct file, or an error.
>   */
> @@ -4804,28 +4802,16 @@ struct file *vfs_lookup_open(struct path *parent, struct qstr *last,
>  	if (IS_ERR(dentry))
>  		return ERR_CAST(dentry);
>  
> -	if (d_really_is_negative(dentry)) {
> +	if (d_is_negative_acquire(dentry)) {

This may be a nit, and you may ignore it as far as I am concerned, but I
feel this reads slightly less clear when the aquire you need for this
case-distincion hides in a function in an if-statement.

In this specific case I'd prefer an explicit

smp_load_acquire(&dentry->d_flags)
if (d_is_negative(dentry)) {
    ...
} else if (other dentry flag check) {
   ...
} ...

Again, feel free to ignore this if you feel otherwise.

Reviewed-by: Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>

-- 
Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>
