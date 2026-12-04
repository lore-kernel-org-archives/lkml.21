Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397013;
	b=eC9GmzCMp+j6uyybBrixRY678fFAb3hKHPoxxCt61LjAW+5o+/1ALe8JBJIANLz999Wy
	 QdLme9GQC07t2bbKAI78DYT8tVqQfV8/5SlIM4HMTaqg6LD0A//eoTOEAuYmrhAhD1+FI
	 lf+EA2W9P2Wl178LvTybBzhqxtY6sBvm6eixDn2ojdxqZg9cUIuudxvu+zZluqbIi7VaC
	 mkbtjcdY04IwFRnvpKTt8if2cjkePrxd2ClOO929PBbmyF/WXNtUt+eDNE9ikpsO18oRA
	 npj5gQTOvtALf/SV/54bTQTiwIQC2xMbEC1jISbCsKnUtLrpcLule39PwU73cDX/2YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397013;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=ER3FeqCWEW7dbeee3+KthDAuQy1Yv7HfqQNSMrGOpko=;
	b=lyEcNDSO/QohQtVefcTFJFrqnXcAj9TatE1vIetxlZcniHGDzYYWJ5mIJcBnKQr7zP2J
	 DDa5AicK4hffA82zGcLVbBByGDFScARQK1b5qqTvaZhzKQe/nKxiHoE05Yp4HcR8/MOeB
	 RHkZaroI1M11Wzi8T9SlZBS/1DlTVx7nvOpYDeI6HstHqeqg4/ofL096NTHz0D1rRO1+p
	 6OY1bsInQ5pSN/IyOZSWSNmKB8HK2MOKYU4yBy5IK9qYmCbnwifjQmx8yvfzcBLI2hHNV
	 267sriE1uB1dpuby9eW4kwI9+v2Jp35Jq51lW1PF+kfFerSpvxtsau9bv35Gv8M1ADA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squebb.ca;
	spf=pass smtp.mailfrom=squebb.ca;
	dkim=pass header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=iW1y9pqp;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RckvXaib;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3664F606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3664F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=squebb.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squebb.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=iW1y9pqp;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RckvXaib
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 4899C14000F2
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:10:12 -0500 (EST)
Received: from stl-imap-02 ([10.204.2.93])
  by stl-compute-04.internal (MEProxy); Fri, 04 Dec 2026 10:10:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796397011;
	 x=1796483411; bh=ER3FeqCWEW7dbeee3+KthDAuQy1Yv7HfqQNSMrGOpko=; b=
	iW1y9pqpdsh4PZttHAgTwGXhNXI1eE+OWml0dPIAB6sZwUYqk0tnHxc60IJKRUqM
	NLVVmAJIvR1PjtPDy2AZGfOu6oIr9EghK2Hhs91vN2tnw8D8gac8zikgTPF3v2Em
	Q5U6+24d1Ysl3d0V8MgDX/j9xIOeXS2nbwWxjryCaxMOV6jPIrUtSaqot41+4yUz
	kt1ZP46wqhI5hMMgb8O/j9pLhE02pOvh66uD33GpX7TBDyLHmkGPhoqOC3w+bcr2
	3ee/8rIjrtRLua+TFmpObR4ljnPXA+Gbl8LfZmfh3j6FIZfFBsI4LwyIzM7Cwe2T
	vj/P3c0La5t5Pgmh4AsEUw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796397011; x=
	1796483411; bh=ER3FeqCWEW7dbeee3+KthDAuQy1Yv7HfqQNSMrGOpko=; b=R
	ckvXaibGBTxWKVs2ymWGfvFnMTvBrFEDXOp35b0+SIWkwOPCfjnFBKMNhZXz4T0N
	Aa+yYwdvUe0awkB4cl/oB2EC8yT+IXdVSPVXSZ4NuO2BRW+JwV7e/RybHWbYyhK9
	mslipMBukvzuYFfLTlrxeVp1/CqNQHLohdRGTKn5iFjzyhdxn6oDNxihdczVRVRK
	U8LlAOFSdxAuhPVIyVTndnlolptPRSyxk5vRbNAYKKhz6cOswwHxqurMV/vL8+76
	NRKbWnsDZTV3Aa8WFhWTZhMjZweLbco9Vw/5KVuloJ8EYv7we5ccs+uiuMF6VaDX
	iUUw2ltc+FLuax7UEyEaw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796397011; d=squebb.ca;
	mf=PG1wZWFyc29uLWxlbm92b0BzcXVlYmIuY2E+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Eee8wpWIk6gNNailx5Ty4kDSR46sN8uPBi1nQqK5+VO21t0
	pAj0DqdJFMZzzhqpopxek9dxZt54OvLWkDooRVR0AYkqZ3sQgtG7Fdmn68nhhTTT
	C8qv1lU9XN0L0mDl9ZnaFi8ZNKU5QlTDq5KV6jcVSYnDvD3cXxvLGpkwSZ9kuQd/
	mj/tVL6S8bl/+bQ9EmKcd4rjyRyHfC+o3X4Y9gCvoV2nmSwwdBVWS5aVDZaWuJsn
	HjSKDYWIQkA+pkXXzo9pWiXuZSjsjK6K+hZfCI4GHuHXHxwT5dSFeF4Td1NpAfPu
	bpZ62VMmG1/4IlnDrfRA0gaazWOJ4weVdMwBl7Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:53o6QHhG7F29+Iso0+QIMfXUJ8QOwCMByWoGUbP4JTQ=:KN1yKj46POq9QaWVo9lxz0JczZbmpQEAXyDvcmgxO6s=;
X-ME-Sender: <xms:0tcSazRr_85IpwtbIAtuBhfbf6_acCKtTmxs69_6aa0FIVsid8lzNg>
    <xme:0tcSa_kwkGS9F94ycyi7lLeAUheTSOsvDTFHNmcVPd-LO3DcDhQ4mdutI4t4L__dl
    vTS1hoEv6KULodkZ7B2krp5m5Y39VlDgryCVI5dpkLeOA0Yd3euWXyF>
X-ME-Proxy-Cause: dmFkZTEyMUQQr7rd6T7s/jsVWy2nhqCuUy0beTAj+fzWaXAWNeIzBUWxcsvYTa2LiRJSmL
    q/7WFXjBx9bm7Qbrv8tNnEiY2DqqL5GBtZDxqQO+QtENRhkVakQBG5JVm0w6gFSy6u5b1v
    cLUrVOZjNDaPgSS5g4qsXT222Dr4hTojJrwpb8FD3NvY4mp173iZ47VIDO3NOwsbqYQVtR
    WOEheHLL2+x/gto5ZacvrvJXrQSbsbsOElaT4oh6ck2ypA8AWzSZzbEC8ID4Y8D5q6g3gJ
    ADLjHf3Q8cPCRcZMlp7PYXV/TqVjLXwGlAt3efGl1SCal5M4PKCQZUXj7QfgoealXz2qYS
    JYtH2kt1/EM0u+3KVkmRotvzgU/5diCyVQnt8U2CbOVSCxjmw12itMm3SY+70nw1u00N77
    QsnGmotEsSfc4FJULiC0KmDb5Il1Mf3FSNxHNqkODnIw6DnyAkWc3VPNc9DKzTSiHVcFUF
    TUSTkKtv+9qec4Y8AW/G0rx/a2/y+uUkHmI7/hajOlXfGKVKUw+tSU37eO7YboLGYTS5r4
    jY5XVG27jfwNMULe8FYb27ly/VLOgTu3e3yZPDE7jKn7kvDvQX8ucLcQhzA2CbufvUD7qK
    uDxMoMcOOktkwqjvlYAM8+22QtOVmaM9wkzsESF9PWXUeQwAKAitCYVUNaHQ
X-ME-Proxy: <xmx:0tcSa4W6Y8jdAtkfhdLyoARHooBpXbA3L233mt8khlW870YCjhcVRQ>
    <xmx:0tcSa6LE6R85PIQyKsM210m1m2ty29U-9EBitN6SPl5PWT4Shgzw7A>
    <xmx:0tcSay2zOe0jHJjzWejnyNZrfEjW8A4iQ1eDufGakoRu4qZwRx4wfA>
    <xmx:0tcSa46MvFOfFiu9JNpoIkDlPJgn7DI9UbzYAF7-Cep3dCtwnWeHeA>
    <xmx:09cSa0ZePBDyXFFT0zT-uYGeTL4b_363RDKzfpmlvqXglKjX67nAa_dE>
Feedback-ID: ibe194615:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 6501B2C00085; Fri,  4 Dec 2026 10:10:10 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ALndKLTFNHzo
Date: Fri, 04 Dec 2026 10:09:49 -0500
From: "Mark Pearson" <mpearson-lenovo@squebb.ca>
To: "Rong Zhang" <i@rong.moe>
Cc: "Derek J . Clark" <derekjohn.clark@gmail.com>,
 "Hans de Goede" <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>,
 linux-kernel@vger.kernel.org
Message-Id: <a5d1feef-e42e-4cba-b3e0-f66231dbf22d@app.fastmail.com>
In-Reply-To: <959f9607dfb935549fd4ce1a14a02ae32654abdc.camel@rong.moe>
References: <mpearson-lenovo@squebb.ca>
 <20261204022032.3074618-1-mpearson-lenovo@squebb.ca>
 <20261204022032.3074618-3-mpearson-lenovo@squebb.ca>
 <959f9607dfb935549fd4ce1a14a02ae32654abdc.camel@rong.moe>
Subject: Re: [PATCH 02/13] platform/x86: lenovo: think-lmi: Clean up attributes if not
 added to list
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Fri, Dec 4, 2026, at 8:20 AM, Rong Zhang wrote:
> Hi Mark,
>
> On Thu, 2026-12-03 at 21:20 -0500, Mark Pearson wrote:
>> If we fail to add an attribute to the attribute_kset list then it will not
>> get freed during the subsequent kobject_put.
>> Make sure to free resources before going ahead with the rest of the
>> cleanup.
>> 
>> Signed-off-by: Mark Pearson <mpearson-lenovo@squebb.ca>
>> ---
>>  drivers/platform/x86/lenovo/think-lmi.c | 87 ++++++++++++++++++-------
>>  1 file changed, 65 insertions(+), 22 deletions(-)
>> 
>> diff --git a/drivers/platform/x86/lenovo/think-lmi.c b/drivers/platform/x86/lenovo/think-lmi.c
>> index c060a0a360ca..63ea212b4bda 100644
>> --- a/drivers/platform/x86/lenovo/think-lmi.c
>> +++ b/drivers/platform/x86/lenovo/think-lmi.c
>> @@ -1444,6 +1444,16 @@ static ssize_t debug_cmd_store(struct kobject *kobj, struct kobj_attribute *attr
>>  static struct kobj_attribute debug_cmd = __ATTR_WO(debug_cmd);
>>  
>>  /* ---- Initialisation --------------------------------------------------------- */
>> +/* Utility function to free record when not in the attribute_kset list */
>> +static void tlmi_free_attr_record(int i)
>> +{
>> +	kfree(tlmi_priv.setting[i]->name);
>> +	kfree(tlmi_priv.setting[i]->display_name);
>> +	kfree(tlmi_priv.setting[i]->possible_values);
>> +	kfree(tlmi_priv.setting[i]);
>> +	tlmi_priv.setting[i] = NULL;
>> +}
>> +
>>  static void tlmi_release_attr(void)
>>  {
>>  	struct kobject *pos, *n;
>> @@ -1461,8 +1471,10 @@ static void tlmi_release_attr(void)
>>  	kset_unregister(tlmi_priv.attribute_kset);
>>  
>>  	/* Free up any saved signatures */
>> -	kfree(tlmi_priv.pwd_admin->signature);
>> -	kfree(tlmi_priv.pwd_admin->save_signature);
>> +	if (tlmi_priv.pwd_admin) {
>> +		kfree(tlmi_priv.pwd_admin->signature);
>> +		kfree(tlmi_priv.pwd_admin->save_signature);
>> +	}
>>  	if (tlmi_priv.pwd_system) {
>>  		kfree(tlmi_priv.pwd_system->signature);
>>  		kfree(tlmi_priv.pwd_system->save_signature);
>> @@ -1495,8 +1507,9 @@ static int tlmi_validate_setting_name(struct kset *attribute_kset, char *name)
>>  
>>  static int tlmi_sysfs_init(void)
>>  {
>> -	int i, ret;
>> +	int i, ret = 0, auth_ret = 0;
>>  
>> +	guard(mutex)(&tlmi_mutex);
>
> It'd better to add a comment explaining what's serialized during
> initialization (gating attribute access?).
>
>>  	tlmi_priv.class_dev = device_create(&firmware_attributes_class, NULL, MKDEV(0, 0),
>>  			NULL, "%s", "thinklmi");
>>  	if (IS_ERR(tlmi_priv.class_dev)) {
>> @@ -1524,14 +1537,15 @@ static int tlmi_sysfs_init(void)
>>  		if (!tlmi_priv.setting[i])
>>  			continue;
>>  
>> +		if (ret) { /* We had a critical failure. Just clean up */
>> +			tlmi_free_attr_record(i);
>> +			continue;
>> +		}
>> +
>>  		/* check for duplicate or reserved values */
>>  		if (tlmi_validate_setting_name(tlmi_priv.attribute_kset,
>>  					       tlmi_priv.setting[i]->display_name) < 0) {
>> -			kfree(tlmi_priv.setting[i]->name);
>> -			kfree(tlmi_priv.setting[i]->display_name);
>> -			kfree(tlmi_priv.setting[i]->possible_values);
>> -			kfree(tlmi_priv.setting[i]);
>> -			tlmi_priv.setting[i] = NULL;
>> +			tlmi_free_attr_record(i);
>>  			continue;
>>  		}
>>  
>> @@ -1539,9 +1553,14 @@ static int tlmi_sysfs_init(void)
>>  		tlmi_priv.setting[i]->kobj.kset = tlmi_priv.attribute_kset;
>>  		ret = kobject_init_and_add(&tlmi_priv.setting[i]->kobj, &tlmi_attr_setting_ktype,
>>  					   NULL, "%s", tlmi_priv.setting[i]->display_name);
>> -		if (ret)
>> -			goto fail_create_attr;
>> +		if (ret) {
>> +			kobject_put(&tlmi_priv.setting[i]->kobj);
>> +			continue; /* use loop to clear remaining items */
>> +		}
>>  	}
>> +	/* Check if we had an error during the attribute creations */
>> +	if (ret)
>> +		goto fail_create_attr;
>>  
>>  	ret = sysfs_create_file(&tlmi_priv.attribute_kset->kobj, &pending_reboot.attr);
>>  	if (ret)
>> @@ -1561,39 +1580,63 @@ static int tlmi_sysfs_init(void)
>>  	tlmi_priv.pwd_admin->kobj.kset = tlmi_priv.authentication_kset;
>>  	ret = kobject_init_and_add(&tlmi_priv.pwd_admin->kobj, &tlmi_pwd_setting_ktype,
>>  				   NULL, "%s", "Admin");
>> -	if (ret)
>> -		goto fail_create_attr;
>> -
>> +	if (ret) {
>> +		kobject_put(&tlmi_priv.pwd_admin->kobj);
>> +		tlmi_priv.pwd_admin = NULL;
>> +		auth_ret = ret;
>> +	}
>
> Let's factor out a helper function like:
>
>    kobj.kset = ...
>    ret = kobject_init_and_add();
>    if (ret) {
>    	...
>    }
>
>>  	tlmi_priv.pwd_power->kobj.kset = tlmi_priv.authentication_kset;
>>  	ret = kobject_init_and_add(&tlmi_priv.pwd_power->kobj, &tlmi_pwd_setting_ktype,
>>  				   NULL, "%s", "Power-on");
>> -	if (ret)
>> -		goto fail_create_attr;
>> +	if (ret) {
>> +		kobject_put(&tlmi_priv.pwd_power->kobj);
>> +		tlmi_priv.pwd_power = NULL;
>> +		auth_ret = ret;
>> +	}
>>  
>>  	if (tlmi_priv.opcode_support) {
>>  		tlmi_priv.pwd_system->kobj.kset = tlmi_priv.authentication_kset;
>>  		ret = kobject_init_and_add(&tlmi_priv.pwd_system->kobj, &tlmi_pwd_setting_ktype,
>>  					   NULL, "%s", "System");
>> -		if (ret)
>> -			goto fail_create_attr;
>> +		if (ret) {
>> +			kobject_put(&tlmi_priv.pwd_system->kobj);
>> +			tlmi_priv.pwd_system = NULL;
>> +			auth_ret = ret;
>> +		}
>>  
>>  		tlmi_priv.pwd_hdd->kobj.kset = tlmi_priv.authentication_kset;
>>  		ret = kobject_init_and_add(&tlmi_priv.pwd_hdd->kobj, &tlmi_pwd_setting_ktype,
>>  					   NULL, "%s", "HDD");
>> -		if (ret)
>> -			goto fail_create_attr;
>> +		if (ret) {
>> +			kobject_put(&tlmi_priv.pwd_hdd->kobj);
>> +			tlmi_priv.pwd_hdd = NULL;
>> +			auth_ret = ret;
>> +		}
>>  
>>  		tlmi_priv.pwd_nvme->kobj.kset = tlmi_priv.authentication_kset;
>>  		ret = kobject_init_and_add(&tlmi_priv.pwd_nvme->kobj, &tlmi_pwd_setting_ktype,
>>  					   NULL, "%s", "NVMe");
>> -		if (ret)
>> -			goto fail_create_attr;
>> +		if (ret) {
>> +			kobject_put(&tlmi_priv.pwd_nvme->kobj);
>> +			tlmi_priv.pwd_nvme = NULL;
>> +			auth_ret = ret;
>> +		}
>> +	}
>> +	/* If one of the auth entries fail, we'd best go and clean up */
>> +	if (auth_ret) {
>> +		ret = auth_ret;
>> +		goto fail_create_attr;
>
> Why would you need to defer the bail-out path?
>
>>  	}
>> -
>>  	return ret;
>>  
>>  fail_create_attr:
>> +	/* Release any kobject items */
>>  	tlmi_release_attr();
>
> tlmi_release_attr() calls kobject_put() without nullifying
> tlmi_priv.pwd_*, so ...
>
>> +	kfree(tlmi_priv.pwd_admin);
>> +	kfree(tlmi_priv.pwd_power);
>> +	kfree(tlmi_priv.pwd_system);
>> +	kfree(tlmi_priv.pwd_hdd);
>> +	kfree(tlmi_priv.pwd_nvme);
>
> a bunch of double free.
>
Thanks - agreed on all the points. Will address in v2

Mark
