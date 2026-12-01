Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094806;
	b=dkhkYWHqdmNbu15tQuC3FogFl+y5YwOGv8caIujXw/Jz7kRSgBV6rZfHn8F4/aB3ReHG
	 5Ykc6luDdhgmX4z0m1GwMc0HgRQw0HsU0KaTCXZ4BTqI1OPRoUdRdVTmofEtA+kEaNdCG
	 KgvNajii32aWVi4AeTUGmaqUlj10OqF90oc9E+i2jH0NsK+4JcjxSboQovBKGk9Xif/ca
	 8eETMcvyT9vO301ggQhRH8VNpm4tok8jATu+QUQufzqzlMpZ0O3Qj+RGhj+6vjiTLrjRm
	 I9oP9Khw2ltmIAIFybXLM+S5ynek4hZn9teZlWZYGsQrr1FW9Wu0Fu6PIKswMnlCX0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094806;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=u8RfcELMeov5FTYu0Mi1Av89HK16QsUPRw/VgNGmu1g=;
	b=5onY5VQJIcaSXUN9IuuANX60FW//uRYcSWz+e1t5DIx8P8OEHydOE2/23NV8dtLKy7UV
	 hnkMFen7/Ak54mWTgdqpOKDQf9Oa9gFVOlKlQ7OWbo3CG8Ui+jZIPr0JGdPtPnxqwXWL2
	 DVWfaB7metnkMHgEGn+T0GjEFzN4woAFeMWbbrF+1xUqrRoqG+tQmZm5mUDhN6c+3hceC
	 WwMEQjTjKpOU+izsKfxH4h4y24GnU4llGvSJrwMFczVqVO2rMt65l61Ythb56cvQ44cYw
	 MAmrxCEwptTgwL7xKSzsUWU4DFDpih91i+3x4FFGf+R1wynTRVf4378N+OHly22Qheg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b="X0f/Z3iG";
	arc=none smtp.remote-ip=95.215.58.146
Received: from mta1.migadu.com (out-146.mta1.migadu.com [95.215.58.146])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA1F8606A336
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 03:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA1F8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=X0f/Z3iG
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=i4n5BTgJ+GHICUHY8xX4Pzwx6hlnP83+ZJHRUc83WmE=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796094802; v=1; x=1796699602;
 b=X0f/Z3iGZINO0j2f78bxpV713OQzA1aqgcE/riEW/Rw31CWdWDwlTCk7KI0SoQ5XNdHs3EfI
 kLD4kZARBeBLksUjuJ+Z1aGzjmWbfdi2asIJPufXtAyo9jnmc0fvf7AeCUf6NOCSL5tp2fNW5Cf
 E2ex9wWh0Ljb1gRxYK7i+aLzkwqFXAgamBGo4OElBHm0S3rDI9mzQXJMPWvSLfII4FbWl+e13b7
 2BnxkDI2G3rE7H1NmNa6oeOI74Uaitc5T51HlTQyjeb2fUyUXZAI0qWz3P3UWOjU6Earlg3Uum7
 SrGjXqFJ+YonnGMpHHbjN/bLZVvfTcXF1Ufa3lUyvwDxQ==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 50734dcdbe0ec340;
	Tue, 01 Dec 2026 03:13:22 +0000
X-Mizu-Trace-ID: 50734dcdbe0ec340
X-Migadu-Flow: FLOW_OUT
Message-ID: <8116c0dc-4eac-486d-ad6a-f676d5400187@chenxiaosong.com>
Date: Tue, 1 Dec 2026 11:13:13 +0800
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
Subject: Re: [PATCH] ksmbd: fail FILE_CREATE of a named stream that exists
To: Ian Bridges <icb@fastmail.org>, linkinjeon@kernel.org
Cc: senozhatsky@chromium.org, tom@talpey.com, linux-cifs@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261201022248.2167102-1-icb@fastmail.org>
Content-Language: en-US
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
In-Reply-To: <20261201022248.2167102-1-icb@fastmail.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Sashiko's comment seems valid: 
https://sashiko.dev/#/patchset/20261201022248.2167102-1-icb%40fastmail.org

We can also include the following changes:
```
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -3690,7 +3690,7 @@ static int smb2_set_ea(struct smb2_ea_info *eabuf, 
unsigned int buf_len,
  static noinline int smb2_set_stream_name_xattr(const struct path *path,
                                                struct ksmbd_file *fp,
                                                char *stream_name, int 
s_type,
-                                              bool *created)
+                                              struct stream *stream, 
bool *created)
  {
         const struct mnt_idmap *idmap = mnt_idmap(path->mnt);
         size_t xattr_stream_size;
@@ -3704,8 +3704,8 @@ static noinline int 
smb2_set_stream_name_xattr(const struct path *path,
         if (rc)
                 return rc;

-       fp->stream.name = xattr_stream_name;
-       fp->stream.size = xattr_stream_size;
+       stream->name = xattr_stream_name;
+       stream->size = xattr_stream_size;

         /* Keep the existing xattr's case for subsequent writes and 
removal. */
         rc = ksmbd_vfs_casexattr_len(idmap,
@@ -5291,13 +5291,20 @@ int smb2_open(struct ksmbd_work *work)
         }

         if (stream_name) {
+               struct stream stream = {};
+
                 rc = smb2_set_stream_name_xattr(&path,
                                                 fp,
                                                 stream_name,
                                                 s_type,
+                                               &stream,
                                                 &stream_created);
-               if (rc)
+               if (rc) {
+                       kfree(stream.name);
                         goto err_out;
+               }
+               /* Only an opened stream may participate in 
delete-on-close. */
+               fp->stream = stream;
                 file_info = FILE_CREATED;
         }
```

On 12/1/26 10:22, Ian Bridges wrote:
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -3712,7 +3712,7 @@ static noinline int smb2_set_stream_name_xattr(const struct path *path,
>   				     xattr_stream_name,
>   				     xattr_stream_size, xattr_stream_name);
>   	if (rc >= 0)
> -		return 0;
> +		return fp->cdoption == FILE_CREATE_LE ? -EEXIST : 0;
>   	if (rc != -ENOENT && rc != -ENODATA)
>   		return rc;
>   

-- 
ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Chinese Homepage: https://chenxiaosong.com
English Homepage: https://chenxiaosong.com/en

